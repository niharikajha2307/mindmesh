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

abstract class AssignedClue
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AssignedClue._({
    this.id,
    required this.roomId,
    required this.clueId,
    required this.slotNumber,
    required this.assignedPlayerId,
    bool? isShared,
    this.sharedAt,
  }) : isShared = isShared ?? false;

  factory AssignedClue({
    int? id,
    required int roomId,
    required int clueId,
    required int slotNumber,
    required int assignedPlayerId,
    bool? isShared,
    DateTime? sharedAt,
  }) = _AssignedClueImpl;

  factory AssignedClue.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssignedClue(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      clueId: jsonSerialization['clueId'] as int,
      slotNumber: jsonSerialization['slotNumber'] as int,
      assignedPlayerId: jsonSerialization['assignedPlayerId'] as int,
      isShared: jsonSerialization['isShared'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isShared']),
      sharedAt: jsonSerialization['sharedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['sharedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roomId;

  int clueId;

  int slotNumber;

  int assignedPlayerId;

  bool isShared;

  DateTime? sharedAt;

  /// Returns a shallow copy of this [AssignedClue]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AssignedClue copyWith({
    int? id,
    int? roomId,
    int? clueId,
    int? slotNumber,
    int? assignedPlayerId,
    bool? isShared,
    DateTime? sharedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssignedClue',
      if (id != null) 'id': id,
      'roomId': roomId,
      'clueId': clueId,
      'slotNumber': slotNumber,
      'assignedPlayerId': assignedPlayerId,
      'isShared': isShared,
      if (sharedAt != null) 'sharedAt': sharedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssignedClue',
      if (id != null) 'id': id,
      'roomId': roomId,
      'clueId': clueId,
      'slotNumber': slotNumber,
      'assignedPlayerId': assignedPlayerId,
      'isShared': isShared,
      if (sharedAt != null) 'sharedAt': sharedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssignedClueImpl extends AssignedClue {
  _AssignedClueImpl({
    int? id,
    required int roomId,
    required int clueId,
    required int slotNumber,
    required int assignedPlayerId,
    bool? isShared,
    DateTime? sharedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         clueId: clueId,
         slotNumber: slotNumber,
         assignedPlayerId: assignedPlayerId,
         isShared: isShared,
         sharedAt: sharedAt,
       );

  /// Returns a shallow copy of this [AssignedClue]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AssignedClue copyWith({
    Object? id = _Undefined,
    int? roomId,
    int? clueId,
    int? slotNumber,
    int? assignedPlayerId,
    bool? isShared,
    DateTime? sharedAt = const _isc.$UndefinedDateTime(),
  }) {
    return AssignedClue(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      clueId: clueId ?? this.clueId,
      slotNumber: slotNumber ?? this.slotNumber,
      assignedPlayerId: assignedPlayerId ?? this.assignedPlayerId,
      isShared: isShared ?? this.isShared,
      sharedAt: sharedAt is _isc.UndefinedSentinel ? this.sharedAt : sharedAt,
    );
  }
}
