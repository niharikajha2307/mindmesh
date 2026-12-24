/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:mindmesh_server/src/generated/game/clue_view.dart' as _ipgerd3h;
import 'package:mindmesh_server/src/generated/game/mission_summary.dart'
    as _ioahouso;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'game/assigned_clue.dart' as _iyis12da;
import 'game/clue_view.dart' as _izprtszv;
import 'game/game_exception.dart' as _ij9ms74z;
import 'game/game_room.dart' as _ir7xvwjm;
import 'game/join_room_response.dart' as _ijm0tnra;
import 'game/mission.dart' as _idnag595;
import 'game/mission_clue.dart' as _i4p3apzg;
import 'game/mission_summary.dart' as _i8xsqils;
import 'game/player_summary.dart' as _im47g8mw;
import 'game/room_player.dart' as _isuupteo;
import 'game/room_snapshot.dart' as _im4jyw1y;
import 'game/room_status.dart' as _iut5ah7w;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'game/assigned_clue.dart';
export 'game/clue_view.dart';
export 'game/game_exception.dart';
export 'game/game_room.dart';
export 'game/join_room_response.dart';
export 'game/mission.dart';
export 'game/mission_clue.dart';
export 'game/mission_summary.dart';
export 'game/player_summary.dart';
export 'game/room_player.dart';
export 'game/room_snapshot.dart';
export 'game/room_status.dart';
export 'greetings/greeting.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iyis12da.AssignedClue>,
          _is.getType<_izprtszv.ClueView>,
          _is.getType<_ij9ms74z.GameException>,
          _is.getType<_ir7xvwjm.GameRoom>,
          _is.getType<_ijm0tnra.JoinRoomResponse>,
          _is.getType<_idnag595.Mission>,
          _is.getType<_i4p3apzg.MissionClue>,
          _is.getType<_i8xsqils.MissionSummary>,
          _is.getType<_im47g8mw.PlayerSummary>,
          _is.getType<_isuupteo.RoomPlayer>,
          _is.getType<_im4jyw1y.RoomSnapshot>,
          _is.getType<_iut5ah7w.RoomStatus>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iyis12da.AssignedClue?>,
          _is.getType<_izprtszv.ClueView?>,
          _is.getType<_ij9ms74z.GameException?>,
          _is.getType<_ir7xvwjm.GameRoom?>,
          _is.getType<_ijm0tnra.JoinRoomResponse?>,
          _is.getType<_idnag595.Mission?>,
          _is.getType<_i4p3apzg.MissionClue?>,
          _is.getType<_i8xsqils.MissionSummary?>,
          _is.getType<_im47g8mw.PlayerSummary?>,
          _is.getType<_isuupteo.RoomPlayer?>,
          _is.getType<_im4jyw1y.RoomSnapshot?>,
          _is.getType<_iut5ah7w.RoomStatus?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<List<String>>,
          _is.getType<List<_im47g8mw.PlayerSummary>>,
          _is.getType<List<_izprtszv.ClueView>>,
          _is.getType<List<_ioahouso.MissionSummary>>,
          _is.getType<List<_ipgerd3h.ClueView>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'AssignedClue',
          'ClueView',
          'GameException',
          'GameRoom',
          'JoinRoomResponse',
          'Mission',
          'MissionClue',
          'MissionSummary',
          'PlayerSummary',
          'RoomPlayer',
          'RoomSnapshot',
          'RoomStatus',
          'Greeting',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'assigned_clue',
      dartName: 'AssignedClue',
      schema: 'public',
      module: 'mindmesh',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'clueId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'slotNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'assignedPlayerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isShared',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'sharedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'assigned_clue_fk_0',
          columns: ['roomId'],
          referenceTable: 'game_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'assigned_clue_fk_1',
          columns: ['clueId'],
          referenceTable: 'mission_clue',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'assigned_clue_fk_2',
          columns: ['assignedPlayerId'],
          referenceTable: 'room_player',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'assigned_clue_room_slot_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slotNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'assigned_clue_room_player_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'assignedPlayerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'game_room',
      dartName: 'GameRoom',
      schema: 'public',
      module: 'mindmesh',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'code',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'missionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RoomStatus',
          columnDefault: '\'lobby\'',
        ),
        _isp.ColumnDefinition(
          name: 'hostPlayerId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'currentRound',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'selectedOptionIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'isCorrect',
          columnType: _isp.ColumnType.boolean,
          isNullable: true,
          dartType: 'bool?',
        ),
        _isp.ColumnDefinition(
          name: 'finishedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'game_room_fk_0',
          columns: ['missionId'],
          referenceTable: 'mission',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'game_room__code__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'mission',
      dartName: 'Mission',
      schema: 'public',
      module: 'mindmesh',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'question',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'options',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'correctOptionIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'mission__slug__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'mission_clue',
      dartName: 'MissionClue',
      schema: 'public',
      module: 'mindmesh',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'missionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'slotNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'text',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'mission_clue_fk_0',
          columns: ['missionId'],
          referenceTable: 'mission',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'mission_clue_slot_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'missionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slotNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'room_player',
      dartName: 'RoomPlayer',
      schema: 'public',
      module: 'mindmesh',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'nickname',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'token',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isHost',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'room_player_fk_0',
          columns: ['roomId'],
          referenceTable: 'game_room',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'room_player__token__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'token',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'room_player_room_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iyis12da.AssignedClue) {
      return _iyis12da.AssignedClue.fromJson(data) as T;
    }
    if (t == _izprtszv.ClueView) {
      return _izprtszv.ClueView.fromJson(data) as T;
    }
    if (t == _ij9ms74z.GameException) {
      return _ij9ms74z.GameException.fromJson(data) as T;
    }
    if (t == _ir7xvwjm.GameRoom) {
      return _ir7xvwjm.GameRoom.fromJson(data) as T;
    }
    if (t == _ijm0tnra.JoinRoomResponse) {
      return _ijm0tnra.JoinRoomResponse.fromJson(data) as T;
    }
    if (t == _idnag595.Mission) {
      return _idnag595.Mission.fromJson(data) as T;
    }
    if (t == _i4p3apzg.MissionClue) {
      return _i4p3apzg.MissionClue.fromJson(data) as T;
    }
    if (t == _i8xsqils.MissionSummary) {
      return _i8xsqils.MissionSummary.fromJson(data) as T;
    }
    if (t == _im47g8mw.PlayerSummary) {
      return _im47g8mw.PlayerSummary.fromJson(data) as T;
    }
    if (t == _isuupteo.RoomPlayer) {
      return _isuupteo.RoomPlayer.fromJson(data) as T;
    }
    if (t == _im4jyw1y.RoomSnapshot) {
      return _im4jyw1y.RoomSnapshot.fromJson(data) as T;
    }
    if (t == _iut5ah7w.RoomStatus) {
      return _iut5ah7w.RoomStatus.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _is.getType<_iyis12da.AssignedClue?>()) {
      return (data != null ? _iyis12da.AssignedClue.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izprtszv.ClueView?>()) {
      return (data != null ? _izprtszv.ClueView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ij9ms74z.GameException?>()) {
      return (data != null ? _ij9ms74z.GameException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir7xvwjm.GameRoom?>()) {
      return (data != null ? _ir7xvwjm.GameRoom.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijm0tnra.JoinRoomResponse?>()) {
      return (data != null ? _ijm0tnra.JoinRoomResponse.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_idnag595.Mission?>()) {
      return (data != null ? _idnag595.Mission.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i4p3apzg.MissionClue?>()) {
      return (data != null ? _i4p3apzg.MissionClue.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i8xsqils.MissionSummary?>()) {
      return (data != null ? _i8xsqils.MissionSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_im47g8mw.PlayerSummary?>()) {
      return (data != null ? _im47g8mw.PlayerSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_isuupteo.RoomPlayer?>()) {
      return (data != null ? _isuupteo.RoomPlayer.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_im4jyw1y.RoomSnapshot?>()) {
      return (data != null ? _im4jyw1y.RoomSnapshot.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iut5ah7w.RoomStatus?>()) {
      return (data != null ? _iut5ah7w.RoomStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_im47g8mw.PlayerSummary>) {
      return (data as List)
              .map((e) => deserialize<_im47g8mw.PlayerSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_izprtszv.ClueView>) {
      return (data as List)
              .map((e) => deserialize<_izprtszv.ClueView>(e))
              .toList()
          as T;
    }
    if (t == List<_ioahouso.MissionSummary>) {
      return (data as List)
              .map((e) => deserialize<_ioahouso.MissionSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_ipgerd3h.ClueView>) {
      return (data as List)
              .map((e) => deserialize<_ipgerd3h.ClueView>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iyis12da.AssignedClue => 'AssignedClue',
      _izprtszv.ClueView => 'ClueView',
      _ij9ms74z.GameException => 'GameException',
      _ir7xvwjm.GameRoom => 'GameRoom',
      _ijm0tnra.JoinRoomResponse => 'JoinRoomResponse',
      _idnag595.Mission => 'Mission',
      _i4p3apzg.MissionClue => 'MissionClue',
      _i8xsqils.MissionSummary => 'MissionSummary',
      _im47g8mw.PlayerSummary => 'PlayerSummary',
      _isuupteo.RoomPlayer => 'RoomPlayer',
      _im4jyw1y.RoomSnapshot => 'RoomSnapshot',
      _iut5ah7w.RoomStatus => 'RoomStatus',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('mindmesh.', '');
    }

    switch (data) {
      case _iyis12da.AssignedClue():
        return 'AssignedClue';
      case _izprtszv.ClueView():
        return 'ClueView';
      case _ij9ms74z.GameException():
        return 'GameException';
      case _ir7xvwjm.GameRoom():
        return 'GameRoom';
      case _ijm0tnra.JoinRoomResponse():
        return 'JoinRoomResponse';
      case _idnag595.Mission():
        return 'Mission';
      case _i4p3apzg.MissionClue():
        return 'MissionClue';
      case _i8xsqils.MissionSummary():
        return 'MissionSummary';
      case _im47g8mw.PlayerSummary():
        return 'PlayerSummary';
      case _isuupteo.RoomPlayer():
        return 'RoomPlayer';
      case _im4jyw1y.RoomSnapshot():
        return 'RoomSnapshot';
      case _iut5ah7w.RoomStatus():
        return 'RoomStatus';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AssignedClue') {
      return deserialize<_iyis12da.AssignedClue>(data['data']);
    }
    if (dataClassName == 'ClueView') {
      return deserialize<_izprtszv.ClueView>(data['data']);
    }
    if (dataClassName == 'GameException') {
      return deserialize<_ij9ms74z.GameException>(data['data']);
    }
    if (dataClassName == 'GameRoom') {
      return deserialize<_ir7xvwjm.GameRoom>(data['data']);
    }
    if (dataClassName == 'JoinRoomResponse') {
      return deserialize<_ijm0tnra.JoinRoomResponse>(data['data']);
    }
    if (dataClassName == 'Mission') {
      return deserialize<_idnag595.Mission>(data['data']);
    }
    if (dataClassName == 'MissionClue') {
      return deserialize<_i4p3apzg.MissionClue>(data['data']);
    }
    if (dataClassName == 'MissionSummary') {
      return deserialize<_i8xsqils.MissionSummary>(data['data']);
    }
    if (dataClassName == 'PlayerSummary') {
      return deserialize<_im47g8mw.PlayerSummary>(data['data']);
    }
    if (dataClassName == 'RoomPlayer') {
      return deserialize<_isuupteo.RoomPlayer>(data['data']);
    }
    if (dataClassName == 'RoomSnapshot') {
      return deserialize<_im4jyw1y.RoomSnapshot>(data['data']);
    }
    if (dataClassName == 'RoomStatus') {
      return deserialize<_iut5ah7w.RoomStatus>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('mindmesh', this);
    _iacs.Protocol().registerHostProtocol('mindmesh', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iyis12da.AssignedClue:
        return _iyis12da.AssignedClue.t;
      case _ir7xvwjm.GameRoom:
        return _ir7xvwjm.GameRoom.t;
      case _idnag595.Mission:
        return _idnag595.Mission.t;
      case _i4p3apzg.MissionClue:
        return _i4p3apzg.MissionClue.t;
      case _isuupteo.RoomPlayer:
        return _isuupteo.RoomPlayer.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'mindmesh';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
