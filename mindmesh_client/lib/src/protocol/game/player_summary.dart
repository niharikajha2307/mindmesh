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

abstract class PlayerSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlayerSummary._({
    required this.id,
    required this.nickname,
    required this.isHost,
    required this.joinedAt,
  });

  factory PlayerSummary({
    required int id,
    required String nickname,
    required bool isHost,
    required DateTime joinedAt,
  }) = _PlayerSummaryImpl;

  factory PlayerSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlayerSummary(
      id: jsonSerialization['id'] as int,
      nickname: jsonSerialization['nickname'] as String,
      isHost: _isc.BoolJsonExtension.fromJson(jsonSerialization['isHost']),
      joinedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['joinedAt'],
      ),
    );
  }

  int id;

  String nickname;

  bool isHost;

  DateTime joinedAt;

  /// Returns a shallow copy of this [PlayerSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlayerSummary copyWith({
    int? id,
    String? nickname,
    bool? isHost,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlayerSummary',
      'id': id,
      'nickname': nickname,
      'isHost': isHost,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlayerSummary',
      'id': id,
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

class _PlayerSummaryImpl extends PlayerSummary {
  _PlayerSummaryImpl({
    required int id,
    required String nickname,
    required bool isHost,
    required DateTime joinedAt,
  }) : super._(
         id: id,
         nickname: nickname,
         isHost: isHost,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [PlayerSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlayerSummary copyWith({
    int? id,
    String? nickname,
    bool? isHost,
    DateTime? joinedAt,
  }) {
    return PlayerSummary(
      id: id ?? this.id,
      nickname: nickname ?? this.nickname,
      isHost: isHost ?? this.isHost,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
