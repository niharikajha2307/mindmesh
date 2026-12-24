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
import '../game/clue_view.dart' as _ixy8qkkl;
import '../game/mission_summary.dart' as _i7rdjeqs;
import '../game/player_summary.dart' as _iwwq5fj9;
import '../game/room_status.dart' as _ir0hoo7j;

abstract class RoomSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RoomSnapshot._({
    required this.roomId,
    required this.code,
    required this.status,
    required this.mission,
    required this.players,
    required this.maxPlayers,
    required this.sharedClues,
    required this.totalClues,
    required this.currentRound,
    required this.totalRounds,
    this.selectedOptionIndex,
    this.isCorrect,
    this.correctOptionIndex,
    this.finishedAt,
    required this.createdAt,
  });

  factory RoomSnapshot({
    required int roomId,
    required String code,
    required _ir0hoo7j.RoomStatus status,
    required _i7rdjeqs.MissionSummary mission,
    required List<_iwwq5fj9.PlayerSummary> players,
    required int maxPlayers,
    required List<_ixy8qkkl.ClueView> sharedClues,
    required int totalClues,
    required int currentRound,
    required int totalRounds,
    int? selectedOptionIndex,
    bool? isCorrect,
    int? correctOptionIndex,
    DateTime? finishedAt,
    required DateTime createdAt,
  }) = _RoomSnapshotImpl;

  factory RoomSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomSnapshot(
      roomId: jsonSerialization['roomId'] as int,
      code: jsonSerialization['code'] as String,
      status: _ir0hoo7j.RoomStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      mission: _in8wh0e2.Protocol().deserialize<_i7rdjeqs.MissionSummary>(
        jsonSerialization['mission'],
      ),
      players: _in8wh0e2.Protocol().deserialize<List<_iwwq5fj9.PlayerSummary>>(
        jsonSerialization['players'],
      ),
      maxPlayers: jsonSerialization['maxPlayers'] as int,
      sharedClues: _in8wh0e2.Protocol().deserialize<List<_ixy8qkkl.ClueView>>(
        jsonSerialization['sharedClues'],
      ),
      totalClues: jsonSerialization['totalClues'] as int,
      currentRound: jsonSerialization['currentRound'] as int,
      totalRounds: jsonSerialization['totalRounds'] as int,
      selectedOptionIndex: jsonSerialization['selectedOptionIndex'] as int?,
      isCorrect: jsonSerialization['isCorrect'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isCorrect']),
      correctOptionIndex: jsonSerialization['correctOptionIndex'] as int?,
      finishedAt: jsonSerialization['finishedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['finishedAt'],
            ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  int roomId;

  String code;

  _ir0hoo7j.RoomStatus status;

  _i7rdjeqs.MissionSummary mission;

  List<_iwwq5fj9.PlayerSummary> players;

  int maxPlayers;

  List<_ixy8qkkl.ClueView> sharedClues;

  int totalClues;

  int currentRound;

  int totalRounds;

  int? selectedOptionIndex;

  bool? isCorrect;

  int? correctOptionIndex;

  DateTime? finishedAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [RoomSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RoomSnapshot copyWith({
    int? roomId,
    String? code,
    _ir0hoo7j.RoomStatus? status,
    _i7rdjeqs.MissionSummary? mission,
    List<_iwwq5fj9.PlayerSummary>? players,
    int? maxPlayers,
    List<_ixy8qkkl.ClueView>? sharedClues,
    int? totalClues,
    int? currentRound,
    int? totalRounds,
    int? selectedOptionIndex,
    bool? isCorrect,
    int? correctOptionIndex,
    DateTime? finishedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomSnapshot',
      'roomId': roomId,
      'code': code,
      'status': status.toJson(),
      'mission': mission.toJson(),
      'players': players.toJson(valueToJson: (v) => v.toJson()),
      'maxPlayers': maxPlayers,
      'sharedClues': sharedClues.toJson(valueToJson: (v) => v.toJson()),
      'totalClues': totalClues,
      'currentRound': currentRound,
      'totalRounds': totalRounds,
      if (selectedOptionIndex != null)
        'selectedOptionIndex': selectedOptionIndex,
      if (isCorrect != null) 'isCorrect': isCorrect,
      if (correctOptionIndex != null) 'correctOptionIndex': correctOptionIndex,
      if (finishedAt != null) 'finishedAt': finishedAt?.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomSnapshot',
      'roomId': roomId,
      'code': code,
      'status': status.toJson(),
      'mission': mission.toJsonForProtocol(),
      'players': players.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'maxPlayers': maxPlayers,
      'sharedClues': sharedClues.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'totalClues': totalClues,
      'currentRound': currentRound,
      'totalRounds': totalRounds,
      if (selectedOptionIndex != null)
        'selectedOptionIndex': selectedOptionIndex,
      if (isCorrect != null) 'isCorrect': isCorrect,
      if (correctOptionIndex != null) 'correctOptionIndex': correctOptionIndex,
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

class _RoomSnapshotImpl extends RoomSnapshot {
  _RoomSnapshotImpl({
    required int roomId,
    required String code,
    required _ir0hoo7j.RoomStatus status,
    required _i7rdjeqs.MissionSummary mission,
    required List<_iwwq5fj9.PlayerSummary> players,
    required int maxPlayers,
    required List<_ixy8qkkl.ClueView> sharedClues,
    required int totalClues,
    required int currentRound,
    required int totalRounds,
    int? selectedOptionIndex,
    bool? isCorrect,
    int? correctOptionIndex,
    DateTime? finishedAt,
    required DateTime createdAt,
  }) : super._(
         roomId: roomId,
         code: code,
         status: status,
         mission: mission,
         players: players,
         maxPlayers: maxPlayers,
         sharedClues: sharedClues,
         totalClues: totalClues,
         currentRound: currentRound,
         totalRounds: totalRounds,
         selectedOptionIndex: selectedOptionIndex,
         isCorrect: isCorrect,
         correctOptionIndex: correctOptionIndex,
         finishedAt: finishedAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RoomSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RoomSnapshot copyWith({
    int? roomId,
    String? code,
    _ir0hoo7j.RoomStatus? status,
    _i7rdjeqs.MissionSummary? mission,
    List<_iwwq5fj9.PlayerSummary>? players,
    int? maxPlayers,
    List<_ixy8qkkl.ClueView>? sharedClues,
    int? totalClues,
    int? currentRound,
    int? totalRounds,
    Object? selectedOptionIndex = _Undefined,
    Object? isCorrect = _Undefined,
    Object? correctOptionIndex = _Undefined,
    DateTime? finishedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
  }) {
    return RoomSnapshot(
      roomId: roomId ?? this.roomId,
      code: code ?? this.code,
      status: status ?? this.status,
      mission: mission ?? this.mission.copyWith(),
      players: players ?? this.players.map((e0) => e0.copyWith()).toList(),
      maxPlayers: maxPlayers ?? this.maxPlayers,
      sharedClues:
          sharedClues ?? this.sharedClues.map((e0) => e0.copyWith()).toList(),
      totalClues: totalClues ?? this.totalClues,
      currentRound: currentRound ?? this.currentRound,
      totalRounds: totalRounds ?? this.totalRounds,
      selectedOptionIndex: selectedOptionIndex is int?
          ? selectedOptionIndex
          : this.selectedOptionIndex,
      isCorrect: isCorrect is bool? ? isCorrect : this.isCorrect,
      correctOptionIndex: correctOptionIndex is int?
          ? correctOptionIndex
          : this.correctOptionIndex,
      finishedAt: finishedAt is _isc.UndefinedSentinel
          ? this.finishedAt
          : finishedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
