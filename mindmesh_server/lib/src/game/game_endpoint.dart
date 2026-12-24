import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Manages MindMesh rooms, anonymous players, clue dealing, and live board sync.
class GameEndpoint extends Endpoint {
  static const int maxPlayersPerRoom = 5;
  static const int totalMissionClues = 4;
  static const int cluesPerRound = 4;
  static const int _roomCodeLength = 4;
  static const int _maxCodeAttempts = 20;
  static const String _codeAlphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  static final Random _random = Random.secure();
  static final RegExp _roomCodePattern = RegExp(r'^[A-Z]{4}$');

  static String _roomChannel(int roomId) => 'room:$roomId';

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
        sharedClues: const [],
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

    final response = await session.db.transaction((tx) async {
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
        sharedClues: const [],
        transaction: tx,
      );

      return JoinRoomResponse(
        room: snapshot,
        playerId: player.id!,
        playerToken: token,
        isHost: false,
      );
    });

    await _broadcastSnapshot(session, response.room);
    return response;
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

  /// Starts a lobby mission (host only, 2–5 players) and deals clues round-robin.
  Future<RoomSnapshot> startMission(
    Session session,
    String code,
    String playerToken,
  ) async {
    final cleanCode = _normalizeRoomCode(code);

    final snapshot = await session.db.transaction((tx) async {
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

      final member = await _requireMember(
        session,
        room.id!,
        playerToken,
        transaction: tx,
      );

      if (room.status == RoomStatus.finished) {
        throw GameException(
          code: 'room_finished',
          message: 'This room has already finished.',
        );
      }
      if (room.status != RoomStatus.lobby) {
        throw GameException(
          code: 'game_already_started',
          message: 'This mission has already started.',
        );
      }
      if (!member.isHost || room.hostPlayerId != member.id) {
        throw GameException(
          code: 'host_only',
          message: 'Only the host can start the mission.',
        );
      }

      final players = await RoomPlayer.db.find(
        session,
        where: (t) => t.roomId.equals(room.id!),
        orderByList: (t) => [t.joinedAt.asc(), t.id.asc()],
        transaction: tx,
      );

      if (players.length < 2 || players.length > maxPlayersPerRoom) {
        throw GameException(
          code: 'invalid_player_count',
          message:
              'Need between 2 and $maxPlayersPerRoom players to start the mission.',
        );
      }

      final clues = await MissionClue.db.find(
        session,
        where: (t) => t.missionId.equals(room.missionId),
        orderBy: (t) => t.slotNumber,
        transaction: tx,
      );
      if (clues.isEmpty) {
        throw GameException(
          code: 'mission_clues_missing',
          message: 'This mission has no clues configured.',
        );
      }

      // Deal clues round-robin by join order:
      // 2 players -> 2 each, 3 -> 2/1/1, 4 -> 1 each, 5 -> 1 each + 1 with 0.
      final assignments = <AssignedClue>[
        for (var i = 0; i < clues.length; i++)
          AssignedClue(
            roomId: room.id!,
            clueId: clues[i].id!,
            slotNumber: clues[i].slotNumber,
            assignedPlayerId: players[i % players.length].id!,
            isShared: false,
          ),
      ];
      await AssignedClue.db.insert(session, assignments, transaction: tx);

      final updatedRoom = await GameRoom.db.updateRow(
        session,
        room.copyWith(status: RoomStatus.playing),
        transaction: tx,
      );

      return _buildSnapshot(
        session,
        updatedRoom,
        players: players,
        sharedClues: const [],
        transaction: tx,
      );
    });

    await _broadcastSnapshot(session, snapshot);
    return snapshot;
  }

  /// Returns only the clues assigned to the calling room member.
  Future<List<ClueView>> getMyClues(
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

    final member = await _requireMember(session, room.id!, playerToken);
    if (room.status == RoomStatus.lobby) {
      return [];
    }

    final myAssignments = await AssignedClue.db.find(
      session,
      where: (t) =>
          t.roomId.equals(room.id!) & t.assignedPlayerId.equals(member.id!),
      orderBy: (t) => t.slotNumber,
    );
    final unlocked = room.currentRound * cluesPerRound;
    return _hydrateClues(
      session,
      myAssignments.where((a) => a.slotNumber <= unlocked).toList(),
    );
  }

  /// Reveals one of the calling member's secret clues on the live shared board.
  Future<RoomSnapshot> shareClue(
    Session session,
    String code,
    String playerToken,
    int assignedClueId,
  ) async {
    final cleanCode = _normalizeRoomCode(code);

    final result = await session.db.transaction((tx) async {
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

      final member = await _requireMember(
        session,
        room.id!,
        playerToken,
        transaction: tx,
      );

      if (room.status == RoomStatus.finished) {
        throw GameException(
          code: 'room_finished',
          message: 'This room has already finished.',
        );
      }
      if (room.status != RoomStatus.playing) {
        throw GameException(
          code: 'game_not_playing',
          message: 'Clues can only be shared while the mission is active.',
        );
      }

      final assigned = await AssignedClue.db.findById(
        session,
        assignedClueId,
        transaction: tx,
      );
      if (assigned == null || assigned.roomId != room.id) {
        throw GameException(
          code: 'clue_not_found',
          message: 'That clue could not be found in this room.',
        );
      }
      if (assigned.assignedPlayerId != member.id) {
        throw GameException(
          code: 'not_clue_owner',
          message: 'You can only share your own secret clues.',
        );
      }

      if (assigned.slotNumber > room.currentRound * cluesPerRound) {
        throw GameException(
          code: 'clue_locked',
          message: 'That clue unlocks in a later round.',
        );
      }

      var changed = false;
      if (!assigned.isShared) {
        await AssignedClue.db.updateRow(
          session,
          assigned.copyWith(
            isShared: true,
            sharedAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
        changed = true;
      }

      final snapshot = await _buildSnapshot(session, room, transaction: tx);
      return (snapshot: snapshot, changed: changed);
    });

    if (result.changed) {
      await _broadcastSnapshot(session, result.snapshot);
    }
    return result.snapshot;
  }

  /// Submits the team's final answer once all 4 clues have been shared.
  ///
  /// Any room member can submit. Once finished, the room rejects all further
  /// submissions and broadcasts the final result (including the correct index)
  /// to everyone watching the room.
  Future<RoomSnapshot> submitAnswer(
    Session session,
    String code,
    String playerToken,
    int selectedOptionIndex,
  ) async {
    final cleanCode = _normalizeRoomCode(code);

    final snapshot = await session.db.transaction((tx) async {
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

      await _requireMember(
        session,
        room.id!,
        playerToken,
        transaction: tx,
      );

      if (room.status == RoomStatus.finished) {
        throw GameException(
          code: 'room_finished',
          message: 'This room has already finished.',
        );
      }
      if (room.status != RoomStatus.playing) {
        throw GameException(
          code: 'game_not_playing',
          message: 'Answers can only be submitted while the mission is active.',
        );
      }

      final sharedClues = await _loadSharedClues(
        session,
        room.id!,
        transaction: tx,
      );
      final clueCount = await _countClues(session, room.missionId, tx);
      if (sharedClues.length < clueCount) {
        throw GameException(
          code: 'clues_not_complete',
          message: 'Share all $clueCount clues before submitting an answer.',
        );
      }

      final mission = await Mission.db.findById(
        session,
        room.missionId,
        transaction: tx,
      );
      if (mission == null) {
        throw GameException(
          code: 'mission_not_found',
          message: 'Mission data is missing for this room.',
        );
      }

      if (selectedOptionIndex < 0 ||
          selectedOptionIndex >= mission.options.length) {
        throw GameException(
          code: 'invalid_option',
          message: 'Please select a valid answer option.',
        );
      }

      final correctIndex = mission.correctOptionIndex;
      if (correctIndex == null) {
        throw GameException(
          code: 'mission_misconfigured',
          message: 'This mission is missing its correct answer.',
        );
      }

      final updatedRoom = await GameRoom.db.updateRow(
        session,
        room.copyWith(
          status: RoomStatus.finished,
          selectedOptionIndex: selectedOptionIndex,
          isCorrect: selectedOptionIndex == correctIndex,
          finishedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );

      return _buildSnapshot(
        session,
        updatedRoom,
        mission: mission,
        sharedClues: sharedClues,
        transaction: tx,
      );
    });

    await _broadcastSnapshot(session, snapshot);
    return snapshot;
  }

  /// Unlocks the next round (host only, after this round's clues are shared).
  Future<RoomSnapshot> nextRound(
    Session session,
    String code,
    String playerToken,
  ) async {
    final cleanCode = _normalizeRoomCode(code);

    final snapshot = await session.db.transaction((tx) async {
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

      final member = await _requireMember(
        session,
        room.id!,
        playerToken,
        transaction: tx,
      );
      if (!member.isHost) {
        throw GameException(
          code: 'host_only',
          message: 'Only the host can start the next round.',
        );
      }
      if (room.status != RoomStatus.playing) {
        throw GameException(
          code: 'game_not_playing',
          message: 'The mission is not active.',
        );
      }

      final clueCount = await _countClues(session, room.missionId, tx);
      final shared = await _loadSharedClues(session, room.id!, transaction: tx);
      if (room.currentRound * cluesPerRound >= clueCount) {
        throw GameException(
          code: 'no_more_rounds',
          message: 'This is already the final round.',
        );
      }
      if (shared.length < room.currentRound * cluesPerRound) {
        throw GameException(
          code: 'round_not_complete',
          message: 'Share every clue in this round first.',
        );
      }

      final updated = await GameRoom.db.updateRow(
        session,
        room.copyWith(currentRound: room.currentRound + 1),
        transaction: tx,
      );
      return _buildSnapshot(session, updated, transaction: tx);
    });

    await _broadcastSnapshot(session, snapshot);
    return snapshot;
  }

  Future<int> _countClues(Session session, int missionId, Transaction? tx) {
    return MissionClue.db.count(
      session,
      where: (t) => t.missionId.equals(missionId),
      transaction: tx,
    );
  }

  /// Streams the current DB state immediately and then all live room updates.
  ///
  /// Existing room members reconnecting with their token always receive the
  /// latest committed state from PostgreSQL first.
  Stream<RoomSnapshot> watchRoom(
    Session session,
    String code,
    String playerToken,
  ) async* {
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

    // Subscribe before loading the initial snapshot so no update is missed.
    final updates = session.messages.createStream<RoomSnapshot>(
      _roomChannel(room.id!),
    );

    final initialSnapshot = await _buildSnapshot(session, room);
    yield initialSnapshot;

    await for (final snapshot in updates) {
      yield snapshot;
    }
  }

  Future<void> _broadcastSnapshot(
    Session session,
    RoomSnapshot snapshot,
  ) async {
    await session.messages.postMessage(
      _roomChannel(snapshot.roomId),
      snapshot,
    );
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
    List<ClueView>? sharedClues,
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

    final resolvedSharedClues =
        sharedClues ??
        await _loadSharedClues(session, room.id!, transaction: transaction);

    final clueCount = await _countClues(
      session,
      room.missionId,
      transaction,
    );

    final isFinished = room.status == RoomStatus.finished;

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
      sharedClues: resolvedSharedClues,
      totalClues: min(clueCount, room.currentRound * cluesPerRound),
      currentRound: room.currentRound,
      totalRounds: (clueCount / cluesPerRound).ceil(),
      selectedOptionIndex: isFinished ? room.selectedOptionIndex : null,
      isCorrect: isFinished ? room.isCorrect : null,
      // Never leak the correct answer before the room is finished.
      correctOptionIndex: isFinished && room.isCorrect == true
          ? resolvedMission.correctOptionIndex
          : null,
      finishedAt: isFinished ? room.finishedAt : null,
      createdAt: room.createdAt,
    );
  }

  Future<List<ClueView>> _loadSharedClues(
    Session session,
    int roomId, {
    Transaction? transaction,
  }) async {
    final shared = await AssignedClue.db.find(
      session,
      where: (t) => t.roomId.equals(roomId) & t.isShared.equals(true),
      orderBy: (t) => t.slotNumber,
      transaction: transaction,
    );
    return _hydrateClues(session, shared, transaction: transaction);
  }

  Future<List<ClueView>> _hydrateClues(
    Session session,
    List<AssignedClue> assignments, {
    Transaction? transaction,
  }) async {
    if (assignments.isEmpty) {
      return [];
    }

    final clueIds = assignments.map((a) => a.clueId).toSet();
    final missionClues = await MissionClue.db.find(
      session,
      where: (t) => t.id.inSet(clueIds),
      transaction: transaction,
    );
    final textById = {for (final c in missionClues) c.id!: c.text};

    return [
      for (final a in assignments)
        ClueView(
          assignedClueId: a.id!,
          slotNumber: a.slotNumber,
          text: textById[a.clueId] ?? '',
          isShared: a.isShared,
          sharedAt: a.sharedAt,
        ),
    ];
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
