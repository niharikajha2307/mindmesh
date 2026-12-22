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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class RoomPlayer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomPlayer._({
    this.id,
    required this.roomId,
    required this.nickname,
    bool? isHost,
    DateTime? joinedAt,
  }) : isHost = isHost ?? false,
       joinedAt = joinedAt ?? DateTime.now();

  factory RoomPlayer({
    int? id,
    required int roomId,
    required String nickname,
    bool? isHost,
    DateTime? joinedAt,
  }) = _RoomPlayerImpl;

  factory RoomPlayer.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomPlayer(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      nickname: jsonSerialization['nickname'] as String,
      isHost: jsonSerialization['isHost'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isHost']),
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  String nickname;

  bool isHost;

  DateTime joinedAt;

  /// Returns a shallow copy of this [RoomPlayer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomPlayer copyWith({
    int? id,
    int? roomId,
    String? nickname,
    bool? isHost,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomPlayer',
      if (id != null) 'id': id,
      'roomId': roomId,
      'nickname': nickname,
      'isHost': isHost,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomPlayer',
      if (id != null) 'id': id,
      'roomId': roomId,
      'nickname': nickname,
      'isHost': isHost,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomPlayerImpl extends RoomPlayer {
  _RoomPlayerImpl({
    int? id,
    required int roomId,
    required String nickname,
    bool? isHost,
    DateTime? joinedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         nickname: nickname,
         isHost: isHost,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [RoomPlayer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomPlayer copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? nickname,
    bool? isHost,
    DateTime? joinedAt,
  }) {
    return RoomPlayer(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      nickname: nickname ?? this.nickname,
      isHost: isHost ?? this.isHost,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
