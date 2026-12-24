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
import '../game/room_status.dart' as _ir0hoo7j;

abstract class GameRoom
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GameRoom._({
    this.id,
    required this.code,
    required this.missionId,
    _ir0hoo7j.RoomStatus? status,
    this.hostPlayerId,
    int? currentRound,
    this.selectedOptionIndex,
    this.isCorrect,
    this.finishedAt,
    DateTime? createdAt,
  }) : status = status ?? _ir0hoo7j.RoomStatus.lobby,
       currentRound = currentRound ?? 1,
       createdAt = createdAt ?? DateTime.now();

  factory GameRoom({
    int? id,
    required String code,
    required int missionId,
    _ir0hoo7j.RoomStatus? status,
    int? hostPlayerId,
    int? currentRound,
    int? selectedOptionIndex,
    bool? isCorrect,
    DateTime? finishedAt,
    DateTime? createdAt,
  }) = _GameRoomImpl;

  factory GameRoom.fromJson(Map<String, dynamic> jsonSerialization) {
    return GameRoom(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      missionId: jsonSerialization['missionId'] as int,
      status: jsonSerialization['status'] == null
          ? null
          : _ir0hoo7j.RoomStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      hostPlayerId: jsonSerialization['hostPlayerId'] as int?,
      currentRound: jsonSerialization['currentRound'] as int?,
      selectedOptionIndex: jsonSerialization['selectedOptionIndex'] as int?,
      isCorrect: jsonSerialization['isCorrect'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isCorrect']),
      finishedAt: jsonSerialization['finishedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['finishedAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  int missionId;

  _ir0hoo7j.RoomStatus status;

  int? hostPlayerId;

  int currentRound;

  int? selectedOptionIndex;

  bool? isCorrect;

  DateTime? finishedAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [GameRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GameRoom copyWith({
    int? id,
    String? code,
    int? missionId,
    _ir0hoo7j.RoomStatus? status,
    int? hostPlayerId,
    int? currentRound,
    int? selectedOptionIndex,
    bool? isCorrect,
    DateTime? finishedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GameRoom',
      if (id != null) 'id': id,
      'code': code,
      'missionId': missionId,
      'status': status.toJson(),
      if (hostPlayerId != null) 'hostPlayerId': hostPlayerId,
      'currentRound': currentRound,
      if (selectedOptionIndex != null)
        'selectedOptionIndex': selectedOptionIndex,
      if (isCorrect != null) 'isCorrect': isCorrect,
      if (finishedAt != null) 'finishedAt': finishedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GameRoom',
      if (id != null) 'id': id,
      'code': code,
      'missionId': missionId,
      'status': status.toJson(),
      if (hostPlayerId != null) 'hostPlayerId': hostPlayerId,
      'currentRound': currentRound,
      if (selectedOptionIndex != null)
        'selectedOptionIndex': selectedOptionIndex,
      if (isCorrect != null) 'isCorrect': isCorrect,
      if (finishedAt != null) 'finishedAt': finishedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GameRoomImpl extends GameRoom {
  _GameRoomImpl({
    int? id,
    required String code,
    required int missionId,
    _ir0hoo7j.RoomStatus? status,
    int? hostPlayerId,
    int? currentRound,
    int? selectedOptionIndex,
    bool? isCorrect,
    DateTime? finishedAt,
    DateTime? createdAt,
  }) : super._(
         id: id,
         code: code,
         missionId: missionId,
         status: status,
         hostPlayerId: hostPlayerId,
         currentRound: currentRound,
         selectedOptionIndex: selectedOptionIndex,
         isCorrect: isCorrect,
         finishedAt: finishedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [GameRoom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GameRoom copyWith({
    Object? id = _Undefined,
    String? code,
    int? missionId,
    _ir0hoo7j.RoomStatus? status,
    Object? hostPlayerId = _Undefined,
    int? currentRound,
    Object? selectedOptionIndex = _Undefined,
    Object? isCorrect = _Undefined,
    DateTime? finishedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return GameRoom(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      missionId: missionId ?? this.missionId,
      status: status ?? this.status,
      hostPlayerId: hostPlayerId is int? ? hostPlayerId : this.hostPlayerId,
      currentRound: currentRound ?? this.currentRound,
      selectedOptionIndex: selectedOptionIndex is int?
          ? selectedOptionIndex
          : this.selectedOptionIndex,
      isCorrect: isCorrect is bool? ? isCorrect : this.isCorrect,
      finishedAt: finishedAt is _isc.UndefinedSentinel
          ? this.finishedAt
          : finishedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
