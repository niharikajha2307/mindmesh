import 'package:shared_preferences/shared_preferences.dart';

/// Minimal room membership data saved locally so refreshes restore the game.
class SavedRoomSession {
  const SavedRoomSession({
    required this.roomCode,
    required this.playerToken,
    required this.playerId,
  });

  final String roomCode;
  final String playerToken;
  final int playerId;
}

/// Persists the active MindMesh room session using `shared_preferences`.
class SessionStorage {
  const SessionStorage._();

  static const _roomCodeKey = 'mindmesh.room_code';
  static const _playerTokenKey = 'mindmesh.player_token';
  static const _playerIdKey = 'mindmesh.player_id';

  static Future<SavedRoomSession?> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final roomCode = prefs.getString(_roomCodeKey);
      final playerToken = prefs.getString(_playerTokenKey);
      final playerId = prefs.getInt(_playerIdKey);

      if (roomCode == null ||
          roomCode.isEmpty ||
          playerToken == null ||
          playerToken.isEmpty ||
          playerId == null) {
        return null;
      }

      return SavedRoomSession(
        roomCode: roomCode,
        playerToken: playerToken,
        playerId: playerId,
      );
    } catch (_) {
      await clear();
      return null;
    }
  }

  static Future<void> save(SavedRoomSession session) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_roomCodeKey, session.roomCode);
    await prefs.setString(_playerTokenKey, session.playerToken);
    await prefs.setInt(_playerIdKey, session.playerId);
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_roomCodeKey);
    await prefs.remove(_playerTokenKey);
    await prefs.remove(_playerIdKey);
  }
}
