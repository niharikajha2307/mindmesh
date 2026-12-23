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

abstract class ClueView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ClueView._({
    required this.assignedClueId,
    required this.slotNumber,
    required this.text,
    required this.isShared,
    this.sharedAt,
  });

  factory ClueView({
    required int assignedClueId,
    required int slotNumber,
    required String text,
    required bool isShared,
    DateTime? sharedAt,
  }) = _ClueViewImpl;

  factory ClueView.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClueView(
      assignedClueId: jsonSerialization['assignedClueId'] as int,
      slotNumber: jsonSerialization['slotNumber'] as int,
      text: jsonSerialization['text'] as String,
      isShared: _isc.BoolJsonExtension.fromJson(jsonSerialization['isShared']),
      sharedAt: jsonSerialization['sharedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['sharedAt']),
    );
  }

  int assignedClueId;

  int slotNumber;

  String text;

  bool isShared;

  DateTime? sharedAt;

  /// Returns a shallow copy of this [ClueView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ClueView copyWith({
    int? assignedClueId,
    int? slotNumber,
    String? text,
    bool? isShared,
    DateTime? sharedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClueView',
      'assignedClueId': assignedClueId,
      'slotNumber': slotNumber,
      'text': text,
      'isShared': isShared,
      if (sharedAt != null) 'sharedAt': sharedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClueView',
      'assignedClueId': assignedClueId,
      'slotNumber': slotNumber,
      'text': text,
      'isShared': isShared,
      if (sharedAt != null) 'sharedAt': sharedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ClueViewImpl extends ClueView {
  _ClueViewImpl({
    required int assignedClueId,
    required int slotNumber,
    required String text,
    required bool isShared,
    DateTime? sharedAt,
  }) : super._(
         assignedClueId: assignedClueId,
         slotNumber: slotNumber,
         text: text,
         isShared: isShared,
         sharedAt: sharedAt,
       );

  /// Returns a shallow copy of this [ClueView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ClueView copyWith({
    int? assignedClueId,
    int? slotNumber,
    String? text,
    bool? isShared,
    DateTime? sharedAt = const _isc.$UndefinedDateTime(),
  }) {
    return ClueView(
      assignedClueId: assignedClueId ?? this.assignedClueId,
      slotNumber: slotNumber ?? this.slotNumber,
      text: text ?? this.text,
      isShared: isShared ?? this.isShared,
      sharedAt: sharedAt is _isc.UndefinedSentinel ? this.sharedAt : sharedAt,
    );
  }
}
