import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Manages MindMesh rooms, anonymous players, and waiting room state.
class GameEndpoint extends Endpoint {
  static const int maxPlayersPerRoom = 5;
  static const int _roomCodeLength = 4;
  static const int _maxCodeAttempts = 20;
  static const String _codeAlphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  static final Random _random = Random.secure();
  static final RegExp _roomCodePattern = RegExp(r'^[A-Z]{4}$');

  /// Lists all available missions without exposing any correct answer.
  Future<List<MissionSummary>> listMissions(Session session) async {
    final missions = await Mission.db.find(
      session,
      orderBy: (t) => t.id,
    );
    return missions.map(_toMissionSummary).toList();
  }

  /// Creates a new waiting room for [missionId] with the caller as host.
  Future<JoinRoomResponse> createRoom(
    Session session,
    String nickname,
    int missionId,
  ) async {
    final cleanName = _validateNickname(nickname);
    final mission = await Mission.db.findById(session, missionId);
    if (mission == null) {
      throw GameException(
        code: 'mission_not_found',
        message: 'Selected mission could not be found.',
      );
    }

    final code = await _generateUniqueRoomCode(session);
    final token = _generatePlayerToken();

    return session.db.transaction((tx) async {
      var room = await GameRoom.db.insertRow(
        session,
        GameRoom(
          code: code,
          missionId: mission.id!,
          status: RoomStatus.lobby,
        ),
        transaction: tx,
      );

      final host = await RoomPlayer.db.insertRow(
        session,
        RoomPlayer(
          roomId: room.id!,
          nickname: cleanName,
          token: token,
          isHost: true,
        ),
        transaction: tx,
      );

      room = await GameRoom.db.updateRow(
        session,
        room.copyWith(hostPlayerId: host.id),
        transaction: tx,
      );

      final snapshot = await _buildSnapshot(
        session,
        room,
        mission: mission,
        players: [host],
        transaction: tx,
      );

      return JoinRoomResponse(
        room: snapshot,
        playerId: host.id!,
        playerToken: token,
        isHost: true,
      );
    });
  }

  /// Joins an existing lobby room using a 4-letter [code] and [nickname].
  ///
  /// Brand-new players are rejected once a mission has started or finished.
  Future<JoinRoomResponse> joinRoom(
    Session session,
    String code,
    String nickname,
  ) async {
    final cleanCode = _normalizeRoomCode(code);
    final cleanName = _validateNickname(nickname);

    return session.db.transaction((tx) async {
      final room = await GameRoom.db.findFirstRow(
        session,
        where: (t) => t.code.equals(cleanCode),
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );

      if (room == null) {
        throw GameException(
          code: 'room_not_found',
          message: 'No room found with code $cleanCode.',
        );
      }
      if (room.status == RoomStatus.finished) {
        throw GameException(
          code: 'room_finished',
          message: 'This room has already finished.',
        );
      }
      if (room.status != RoomStatus.lobby) {
        throw GameException(
          code: 'game_already_started',
          message: 'This mission has already started. New players cannot join.',
        );
      }

      final existingPlayers = await RoomPlayer.db.find(
        session,
        where: (t) => t.roomId.equals(room.id!),
        orderByList: (t) => [t.joinedAt.asc(), t.id.asc()],
        transaction: tx,
      );

      if (existingPlayers.length >= maxPlayersPerRoom) {
        throw GameException(
          code: 'room_full',
          message: 'This room is full (maximum $maxPlayersPerRoom players).',
        );
      }

      final token = _generatePlayerToken();
      final player = await RoomPlayer.db.insertRow(
        session,
        RoomPlayer(
          roomId: room.id!,
          nickname: cleanName,
          token: token,
          isHost: false,
        ),
        transaction: tx,
      );

      final snapshot = await _buildSnapshot(
        session,
        room,
        players: [...existingPlayers, player],
        transaction: tx,
      );

      return JoinRoomResponse(
        room: snapshot,
        playerId: player.id!,
        playerToken: token,
        isHost: false,
      );
    });
  }

  /// Returns the current room state for a verified member of [code].
  Future<RoomSnapshot> getRoomState(
    Session session,
    String code,
    String playerToken,
  ) async {
    final cleanCode = _normalizeRoomCode(code);
    final room = await GameRoom.db.findFirstRow(
      session,
      where: (t) => t.code.equals(cleanCode),
    );
    if (room == null) {
      throw GameException(
        code: 'room_not_found',
        message: 'No room found with code $cleanCode.',
      );
    }

    await _requireMember(session, room.id!, playerToken);
    return _buildSnapshot(session, room);
  }

  Future<RoomPlayer> _requireMember(
    Session session,
    int roomId,
    String playerToken, {
    Transaction? transaction,
  }) async {
    if (playerToken.trim().isEmpty) {
      throw GameException(
        code: 'unauthorized',
        message: 'You are not a member of this room.',
      );
    }

    final member = await RoomPlayer.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId) & t.token.equals(playerToken),
      transaction: transaction,
    );
    if (member == null) {
      throw GameException(
        code: 'unauthorized',
        message: 'You are not a member of this room.',
      );
    }
    return member;
  }

  Future<RoomSnapshot> _buildSnapshot(
    Session session,
    GameRoom room, {
    Mission? mission,
    List<RoomPlayer>? players,
    Transaction? transaction,
  }) async {
    final resolvedMission =
        mission ??
        await Mission.db.findById(
          session,
          room.missionId,
          transaction: transaction,
        );
    if (resolvedMission == null) {
      throw GameException(
        code: 'mission_not_found',
        message: 'Mission data is missing for this room.',
      );
    }

    final resolvedPlayers =
        players ??
        await RoomPlayer.db.find(
          session,
          where: (t) => t.roomId.equals(room.id!),
          orderByList: (t) => [t.joinedAt.asc(), t.id.asc()],
          transaction: transaction,
        );

    return RoomSnapshot(
      roomId: room.id!,
      code: room.code,
      status: room.status,
      mission: _toMissionSummary(resolvedMission),
      players: resolvedPlayers
          .map(
            (p) => PlayerSummary(
              id: p.id!,
              nickname: p.nickname,
              isHost: p.isHost,
              joinedAt: p.joinedAt,
            ),
          )
          .toList(),
      maxPlayers: maxPlayersPerRoom,
      createdAt: room.createdAt,
    );
  }

  MissionSummary _toMissionSummary(Mission mission) {
    return MissionSummary(
      id: mission.id!,
      slug: mission.slug,
      title: mission.title,
      question: mission.question,
      options: mission.options,
    );
  }

  String _validateNickname(String nickname) {
    final clean = nickname.trim();
    if (clean.isEmpty) {
      throw GameException(
        code: 'invalid_nickname',
        message: 'Please enter a nickname.',
      );
    }
    if (clean.length > 24) {
      throw GameException(
        code: 'invalid_nickname',
        message: 'Nickname must be 24 characters or fewer.',
      );
    }
    return clean;
  }

  String _normalizeRoomCode(String code) {
    final clean = code.trim().toUpperCase();
    if (!_roomCodePattern.hasMatch(clean)) {
      throw GameException(
        code: 'invalid_room_code',
        message: 'Enter a 4-letter room code (A-Z).',
      );
    }
    return clean;
  }

  Future<String> _generateUniqueRoomCode(Session session) async {
    for (var attempt = 0; attempt < _maxCodeAttempts; attempt++) {
      final candidate = List.generate(
        _roomCodeLength,
        (_) => _codeAlphabet[_random.nextInt(_codeAlphabet.length)],
      ).join();

      final existing = await GameRoom.db.findFirstRow(
        session,
        where: (t) => t.code.equals(candidate),
      );
      if (existing == null) return candidate;
    }

    throw GameException(
      code: 'code_generation_failed',
      message: 'Could not generate a unique room code. Please try again.',
    );
  }

  String _generatePlayerToken() {
    final bytes = List<int>.generate(32, (_) => _random.nextInt(256));
    return base64UrlEncode(bytes).replaceAll('=', '');
  }
}
