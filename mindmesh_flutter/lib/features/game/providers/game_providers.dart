import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindmesh_client/mindmesh_client.dart';

import '../../../client.dart';
import '../data/session_storage.dart';

/// Holds the current player's active room membership, live snapshot, and clues.
class RoomSessionState {
  const RoomSessionState({
    required this.room,
    required this.playerId,
    required this.playerToken,
    required this.isHost,
    this.isLiveConnected = false,
    this.isRefreshing = false,
    this.isStartingMission = false,
    this.isLoadingClues = false,
    this.isSubmittingAnswer = false,
    this.sharingClueId,
    this.myClues = const [],
    this.errorMessage,
    this.actionError,
    this.cluesError,
  });

  final RoomSnapshot room;
  final int playerId;
  final String playerToken;
  final bool isHost;
  final bool isLiveConnected;
  final bool isRefreshing;
  final bool isStartingMission;
  final bool isLoadingClues;
  final bool isSubmittingAnswer;
  final int? sharingClueId;
  final List<ClueView> myClues;
  final String? errorMessage;
  final String? actionError;
  final String? cluesError;

  RoomSessionState copyWith({
    RoomSnapshot? room,
    bool? isLiveConnected,
    bool? isRefreshing,
    bool? isStartingMission,
    bool? isLoadingClues,
    bool? isSubmittingAnswer,
    int? sharingClueId,
    bool clearSharingClueId = false,
    List<ClueView>? myClues,
    String? errorMessage,
    bool clearError = false,
    String? actionError,
    bool clearActionError = false,
    String? cluesError,
    bool clearCluesError = false,
  }) {
    return RoomSessionState(
      room: room ?? this.room,
      playerId: playerId,
      playerToken: playerToken,
      isHost: isHost,
      isLiveConnected: isLiveConnected ?? this.isLiveConnected,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      isStartingMission: isStartingMission ?? this.isStartingMission,
      isLoadingClues: isLoadingClues ?? this.isLoadingClues,
      isSubmittingAnswer: isSubmittingAnswer ?? this.isSubmittingAnswer,
      sharingClueId: clearSharingClueId
          ? null
          : (sharingClueId ?? this.sharingClueId),
      myClues: myClues ?? this.myClues,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      actionError: clearActionError ? null : (actionError ?? this.actionError),
      cluesError: clearCluesError ? null : (cluesError ?? this.cluesError),
    );
  }
}

/// Loads the available MindMesh missions from the server.
final missionsProvider = FutureProvider<List<MissionSummary>>((ref) async {
  return client.game.listMissions();
});

/// Restores a previously saved room session once when the app starts.
final sessionRestoreProvider = FutureProvider<void>((ref) async {
  await ref.read(roomSessionProvider.notifier).restoreSession();
});

/// Manages room membership, Serverpod live streaming, clue loading, and sharing.
final roomSessionProvider =
    NotifierProvider<RoomSessionController, RoomSessionState?>(
      RoomSessionController.new,
    );

class RoomSessionController extends Notifier<RoomSessionState?> {
  StreamSubscription<RoomSnapshot>? _roomSub;
  Timer? _reconnectTimer;
  int _streamGeneration = 0;

  @override
  RoomSessionState? build() {
    ref.onDispose(_cancelStream);
    return null;
  }

  Future<void> restoreSession() async {
    final saved = await SessionStorage.load();
    if (saved == null) return;

    try {
      final snapshot = await client.game.getRoomState(
        saved.roomCode,
        saved.playerToken,
      );
      final me = snapshot.players
          .where((p) => p.id == saved.playerId)
          .firstOrNull;
      if (me == null) {
        await SessionStorage.clear();
        return;
      }

      _cancelStream();
      state = RoomSessionState(
        room: snapshot,
        playerId: saved.playerId,
        playerToken: saved.playerToken,
        isHost: me.isHost,
      );
      _startWatching(snapshot.code, saved.playerToken);
      if (snapshot.status != RoomStatus.lobby) {
        unawaited(loadMyClues());
      }
    } on GameException catch (error) {
      if (_isInvalidSessionError(error)) {
        await SessionStorage.clear();
      }
    } catch (_) {
      // Keep the saved session on transient network failures.
    }
  }

  Future<String?> createRoom({
    required String nickname,
    required int missionId,
  }) async {
    try {
      final response = await client.game.createRoom(nickname, missionId);
      _cancelStream();
      state = RoomSessionState(
        room: response.room,
        playerId: response.playerId,
        playerToken: response.playerToken,
        isHost: response.isHost,
      );
      await SessionStorage.save(
        SavedRoomSession(
          roomCode: response.room.code,
          playerToken: response.playerToken,
          playerId: response.playerId,
        ),
      );
      _startWatching(response.room.code, response.playerToken);
      return null;
    } catch (error) {
      return formatGameError(error);
    }
  }

  Future<String?> joinRoom({
    required String code,
    required String nickname,
  }) async {
    try {
      final response = await client.game.joinRoom(code, nickname);
      _cancelStream();
      state = RoomSessionState(
        room: response.room,
        playerId: response.playerId,
        playerToken: response.playerToken,
        isHost: response.isHost,
      );
      await SessionStorage.save(
        SavedRoomSession(
          roomCode: response.room.code,
          playerToken: response.playerToken,
          playerId: response.playerId,
        ),
      );
      _startWatching(response.room.code, response.playerToken);
      return null;
    } catch (error) {
      return formatGameError(error);
    }
  }

  void _startWatching(String code, String token) {
    _roomSub?.cancel();
    _reconnectTimer?.cancel();
    final gen = ++_streamGeneration;

    _roomSub = client.game
        .watchRoom(code, token)
        .listen(
          (snapshot) {
            if (gen != _streamGeneration) return;
            final latest = state;
            if (latest == null || latest.playerToken != token) return;

            final enteredPlaying =
                latest.room.status == RoomStatus.lobby &&
                snapshot.status != RoomStatus.lobby;

            final updatedMyClues = _syncSharedFlags(
              latest.myClues,
              snapshot.sharedClues,
            );

            state = latest.copyWith(
              room: snapshot,
              myClues: updatedMyClues,
              isLiveConnected: true,
              clearError: true,
            );

            if (enteredPlaying ||
                latest.room.currentRound != snapshot.currentRound) {
              unawaited(loadMyClues());
            }
          },
          onError: (Object error) {
            if (gen != _streamGeneration) return;
            final latest = state;
            if (latest == null || latest.playerToken != token) return;

            if (error is GameException && _isInvalidSessionError(error)) {
              _cancelStream();
              unawaited(SessionStorage.clear());
              state = null;
              return;
            }

            state = latest.copyWith(
              isLiveConnected: false,
              errorMessage: 'Connection lost. Reconnecting to live board...',
            );
            _scheduleReconnect(code, token, gen);
          },
          onDone: () {
            if (gen != _streamGeneration) return;
            final latest = state;
            if (latest == null || latest.playerToken != token) return;
            state = latest.copyWith(isLiveConnected: false);
            _scheduleReconnect(code, token, gen);
          },
        );
  }

  void _scheduleReconnect(String code, String token, int gen) {
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(const Duration(seconds: 2), () {
      if (gen != _streamGeneration) return;
      final latest = state;
      if (latest == null || latest.playerToken != token) return;
      _startWatching(code, token);
    });
  }

  void _cancelStream() {
    _streamGeneration++;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _roomSub?.cancel();
    _roomSub = null;
  }

  Future<void> refreshRoom({bool silent = false}) async {
    final current = state;
    if (current == null || current.isRefreshing) return;

    if (!silent) {
      state = current.copyWith(isRefreshing: true, clearError: true);
    }

    try {
      final updated = await client.game.getRoomState(
        current.room.code,
        current.playerToken,
      );
      final latest = state;
      if (latest == null || latest.playerToken != current.playerToken) return;
      final enteredPlaying =
          latest.room.status == RoomStatus.lobby &&
          updated.status != RoomStatus.lobby;
      state = latest.copyWith(
        room: updated,
        myClues: _syncSharedFlags(latest.myClues, updated.sharedClues),
        isRefreshing: false,
        clearError: true,
      );
      if (enteredPlaying || latest.room.currentRound != updated.currentRound) {
        unawaited(loadMyClues());
      }
    } catch (error) {
      final latest = state;
      if (latest == null || latest.playerToken != current.playerToken) return;
      state = latest.copyWith(
        isRefreshing: false,
        errorMessage: formatGameError(error),
      );
    }
  }

  Future<void> startMission() async {
    final current = state;
    if (current == null || current.isStartingMission) return;

    state = current.copyWith(isStartingMission: true, clearActionError: true);

    try {
      final updated = await client.game.startMission(
        current.room.code,
        current.playerToken,
      );
      final latest = state;
      if (latest == null || latest.playerToken != current.playerToken) return;
      state = latest.copyWith(
        room: updated,
        isStartingMission: false,
        clearActionError: true,
      );
      await loadMyClues();
    } catch (error) {
      final latest = state;
      if (latest == null || latest.playerToken != current.playerToken) return;
      state = latest.copyWith(
        isStartingMission: false,
        actionError: formatGameError(error),
      );
    }
  }

  Future<void> nextRound() async {
    final current = state;
    if (current == null) return;

    try {
      final updated = await client.game.nextRound(
        current.room.code,
        current.playerToken,
      );
      final latest = state;
      if (latest == null || latest.playerToken != current.playerToken) return;
      state = latest.copyWith(room: updated, clearActionError: true);
      await loadMyClues();
    } catch (error) {
      final latest = state;
      if (latest == null || latest.playerToken != current.playerToken) return;
      state = latest.copyWith(actionError: formatGameError(error));
    }
  }

  Future<void> loadMyClues() async {
    final current = state;
    if (current == null || current.isLoadingClues) return;

    state = current.copyWith(isLoadingClues: true, clearCluesError: true);

    try {
      final clues = await client.game.getMyClues(
        current.room.code,
        current.playerToken,
      );
      final latest = state;
      if (latest == null || latest.playerToken != current.playerToken) return;
      state = latest.copyWith(
        myClues: _syncSharedFlags(clues, latest.room.sharedClues),
        isLoadingClues: false,
        clearCluesError: true,
      );
    } catch (error) {
      final latest = state;
      if (latest == null || latest.playerToken != current.playerToken) return;
      state = latest.copyWith(
        isLoadingClues: false,
        cluesError: formatGameError(error),
      );
    }
  }

  Future<void> shareClue(int assignedClueId) async {
    final current = state;
    if (current == null || current.sharingClueId != null) return;

    state = current.copyWith(
      sharingClueId: assignedClueId,
      clearActionError: true,
    );

    try {
      final updated = await client.game.shareClue(
        current.room.code,
        current.playerToken,
        assignedClueId,
      );
      final latest = state;
      if (latest == null || latest.playerToken != current.playerToken) return;
      state = latest.copyWith(
        room: updated,
        myClues: _syncSharedFlags(latest.myClues, updated.sharedClues),
        clearSharingClueId: true,
        clearActionError: true,
      );
    } catch (error) {
      final latest = state;
      if (latest == null || latest.playerToken != current.playerToken) return;
      state = latest.copyWith(
        clearSharingClueId: true,
        actionError: formatGameError(error),
      );
    }
  }

  Future<void> submitAnswer(int selectedOptionIndex) async {
    final current = state;
    if (current == null || current.isSubmittingAnswer) return;

    state = current.copyWith(isSubmittingAnswer: true, clearActionError: true);

    try {
      final updated = await client.game.submitAnswer(
        current.room.code,
        current.playerToken,
        selectedOptionIndex,
      );
      final latest = state;
      if (latest == null || latest.playerToken != current.playerToken) return;
      state = latest.copyWith(
        room: updated,
        isSubmittingAnswer: false,
        clearActionError: true,
      );
    } catch (error) {
      final latest = state;
      if (latest == null || latest.playerToken != current.playerToken) return;
      state = latest.copyWith(
        isSubmittingAnswer: false,
        actionError: formatGameError(error),
      );
    }
  }

  void leaveRoom() {
    _cancelStream();
    unawaited(SessionStorage.clear());
    state = null;
  }

  bool _isInvalidSessionError(GameException error) {
    return error.code == 'unauthorized' ||
        error.code == 'room_not_found' ||
        error.code == 'invalid_room_code';
  }

  List<ClueView> _syncSharedFlags(
    List<ClueView> myClues,
    List<ClueView> sharedClues,
  ) {
    if (myClues.isEmpty || sharedClues.isEmpty) return myClues;
    final sharedById = {for (final c in sharedClues) c.assignedClueId: c};
    return [
      for (final clue in myClues)
        if (sharedById[clue.assignedClueId] case final shared?)
          clue.copyWith(isShared: true, sharedAt: shared.sharedAt)
        else
          clue,
    ];
  }
}

/// Converts server errors into short, user-friendly messages.
String formatGameError(Object error) {
  if (error is GameException) {
    return error.message;
  }
  return 'Could not reach the server. Please check the connection and try again.';
}
