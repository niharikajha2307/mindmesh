/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:mindmesh_client/src/protocol/protocol.dart' as _in8wh0e2;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../game/room_snapshot.dart' as _ig8oam3i;

abstract class JoinRoomResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  JoinRoomResponse._({
    required this.room,
    required this.playerId,
    required this.playerToken,
    required this.isHost,
  });

  factory JoinRoomResponse({
    required _ig8oam3i.RoomSnapshot room,
    required int playerId,
    required String playerToken,
    required bool isHost,
  }) = _JoinRoomResponseImpl;

  factory JoinRoomResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return JoinRoomResponse(
      room: _in8wh0e2.Protocol().deserialize<_ig8oam3i.RoomSnapshot>(
        jsonSerialization['room'],
      ),
      playerId: jsonSerialization['playerId'] as int,
      playerToken: jsonSerialization['playerToken'] as String,
      isHost: _isc.BoolJsonExtension.fromJson(jsonSerialization['isHost']),
    );
  }

  _ig8oam3i.RoomSnapshot room;

  int playerId;

  String playerToken;

  bool isHost;

  /// Returns a shallow copy of this [JoinRoomResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  JoinRoomResponse copyWith({
    _ig8oam3i.RoomSnapshot? room,
    int? playerId,
    String? playerToken,
    bool? isHost,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JoinRoomResponse',
      'room': room.toJson(),
      'playerId': playerId,
      'playerToken': playerToken,
      'isHost': isHost,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JoinRoomResponse',
      'room': room.toJsonForProtocol(),
      'playerId': playerId,
      'playerToken': playerToken,
      'isHost': isHost,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _JoinRoomResponseImpl extends JoinRoomResponse {
  _JoinRoomResponseImpl({
    required _ig8oam3i.RoomSnapshot room,
    required int playerId,
    required String playerToken,
    required bool isHost,
  }) : super._(
         room: room,
         playerId: playerId,
         playerToken: playerToken,
         isHost: isHost,
       );

  /// Returns a shallow copy of this [JoinRoomResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  JoinRoomResponse copyWith({
    _ig8oam3i.RoomSnapshot? room,
    int? playerId,
    String? playerToken,
    bool? isHost,
  }) {
    return JoinRoomResponse(
      room: room ?? this.room.copyWith(),
      playerId: playerId ?? this.playerId,
      playerToken: playerToken ?? this.playerToken,
      isHost: isHost ?? this.isHost,
    );
  }
}
