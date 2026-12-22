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

abstract class MissionClue
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MissionClue._({
    this.id,
    required this.missionId,
    required this.slotNumber,
    required this.text,
  });

  factory MissionClue({
    int? id,
    required int missionId,
    required int slotNumber,
    required String text,
  }) = _MissionClueImpl;

  factory MissionClue.fromJson(Map<String, dynamic> jsonSerialization) {
    return MissionClue(
      id: jsonSerialization['id'] as int?,
      missionId: jsonSerialization['missionId'] as int,
      slotNumber: jsonSerialization['slotNumber'] as int,
      text: jsonSerialization['text'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int missionId;

  int slotNumber;

  String text;

  /// Returns a shallow copy of this [MissionClue]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MissionClue copyWith({
    int? id,
    int? missionId,
    int? slotNumber,
    String? text,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MissionClue',
      if (id != null) 'id': id,
      'missionId': missionId,
      'slotNumber': slotNumber,
      'text': text,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MissionClue',
      if (id != null) 'id': id,
      'missionId': missionId,
      'slotNumber': slotNumber,
      'text': text,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MissionClueImpl extends MissionClue {
  _MissionClueImpl({
    int? id,
    required int missionId,
    required int slotNumber,
    required String text,
  }) : super._(
         id: id,
         missionId: missionId,
         slotNumber: slotNumber,
         text: text,
       );

  /// Returns a shallow copy of this [MissionClue]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MissionClue copyWith({
    Object? id = _Undefined,
    int? missionId,
    int? slotNumber,
    String? text,
  }) {
    return MissionClue(
      id: id is int? ? id : this.id,
      missionId: missionId ?? this.missionId,
      slotNumber: slotNumber ?? this.slotNumber,
      text: text ?? this.text,
    );
  }
}
