import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindmesh_client/mindmesh_client.dart';

import '../../../client.dart';

/// Holds the current player's active room membership and latest snapshot.
class RoomSessionState {
  const RoomSessionState({
    required this.room,
    required this.playerId,
    required this.playerToken,
    required this.isHost,
    this.isRefreshing = false,
    this.errorMessage,
  });

  final RoomSnapshot room;
  final int playerId;
  final String playerToken;
  final bool isHost;
  final bool isRefreshing;
  final String? errorMessage;

  RoomSessionState copyWith({
    RoomSnapshot? room,
    bool? isRefreshing,
    String? errorMessage,
    bool clearError = false,
  }) {
    return RoomSessionState(
      room: room ?? this.room,
      playerId: playerId,
      playerToken: playerToken,
      isHost: isHost,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

/// Loads the available MindMesh missions from the server.
final missionsProvider = FutureProvider<List<MissionSummary>>((ref) async {
  return client.game.listMissions();
});

/// Manages creating, joining, refreshing, and leaving a MindMesh room.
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
      state = latest.copyWith(
        room: updated,
        isRefreshing: false,
        clearError: true,
      );
    } catch (error) {
      final latest = state;
      if (latest == null || latest.playerToken != current.playerToken) return;
      state = latest.copyWith(
        isRefreshing: false,
        errorMessage: formatGameError(error),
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
