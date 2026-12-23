import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindmesh_client/mindmesh_client.dart';

import '../../../client.dart';

/// Holds the current player's active room membership, snapshot, and secret clues.
class RoomSessionState {
  const RoomSessionState({
    required this.room,
    required this.playerId,
    required this.playerToken,
    required this.isHost,
    this.isRefreshing = false,
    this.isStartingMission = false,
    this.isLoadingClues = false,
    this.myClues = const [],
    this.errorMessage,
    this.actionError,
    this.cluesError,
  });

  final RoomSnapshot room;
  final int playerId;
  final String playerToken;
  final bool isHost;
  final bool isRefreshing;
  final bool isStartingMission;
  final bool isLoadingClues;
  final List<ClueView> myClues;
  final String? errorMessage;
  final String? actionError;
  final String? cluesError;

  RoomSessionState copyWith({
    RoomSnapshot? room,
    bool? isRefreshing,
    bool? isStartingMission,
    bool? isLoadingClues,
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
      isRefreshing: isRefreshing ?? this.isRefreshing,
      isStartingMission: isStartingMission ?? this.isStartingMission,
      isLoadingClues: isLoadingClues ?? this.isLoadingClues,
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

/// Manages creating, joining, refreshing, starting, and leaving a MindMesh room.
final roomSessionProvider =
    NotifierProvider<RoomSessionController, RoomSessionState?>(
      RoomSessionController.new,
    );

class RoomSessionController extends Notifier<RoomSessionState?> {
  @override
  RoomSessionState? build() => null;

  Future<String?> createRoom({
    required String nickname,
    required int missionId,
  }) async {
    try {
      final response = await client.game.createRoom(nickname, missionId);
      state = RoomSessionState(
        room: response.room,
        playerId: response.playerId,
        playerToken: response.playerToken,
        isHost: response.isHost,
      );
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
      state = RoomSessionState(
        room: response.room,
        playerId: response.playerId,
        playerToken: response.playerToken,
        isHost: response.isHost,
      );
      return null;
    } catch (error) {
      return formatGameError(error);
    }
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
        isRefreshing: false,
        clearError: true,
      );
      if (enteredPlaying) {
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
        myClues: clues,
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

  void leaveRoom() {
    state = null;
  }
}

/// Converts server errors into short, user-friendly messages.
String formatGameError(Object error) {
  if (error is GameException) {
    return error.message;
  }
  return 'Could not reach the server. Please check the connection and try again.';
}
