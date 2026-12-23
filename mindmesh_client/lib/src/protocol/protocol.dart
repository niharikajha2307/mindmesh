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
import 'package:mindmesh_client/src/protocol/game/clue_view.dart' as _i4i4ggv4;
import 'package:mindmesh_client/src/protocol/game/mission_summary.dart'
    as _iqc8hfvq;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iyis12da.AssignedClue>,
          _isc.getType<_izprtszv.ClueView>,
          _isc.getType<_ij9ms74z.GameException>,
          _isc.getType<_ir7xvwjm.GameRoom>,
          _isc.getType<_ijm0tnra.JoinRoomResponse>,
          _isc.getType<_idnag595.Mission>,
          _isc.getType<_i4p3apzg.MissionClue>,
          _isc.getType<_i8xsqils.MissionSummary>,
          _isc.getType<_im47g8mw.PlayerSummary>,
          _isc.getType<_isuupteo.RoomPlayer>,
          _isc.getType<_im4jyw1y.RoomSnapshot>,
          _isc.getType<_iut5ah7w.RoomStatus>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iyis12da.AssignedClue?>,
          _isc.getType<_izprtszv.ClueView?>,
          _isc.getType<_ij9ms74z.GameException?>,
          _isc.getType<_ir7xvwjm.GameRoom?>,
          _isc.getType<_ijm0tnra.JoinRoomResponse?>,
          _isc.getType<_idnag595.Mission?>,
          _isc.getType<_i4p3apzg.MissionClue?>,
          _isc.getType<_i8xsqils.MissionSummary?>,
          _isc.getType<_im47g8mw.PlayerSummary?>,
          _isc.getType<_isuupteo.RoomPlayer?>,
          _isc.getType<_im4jyw1y.RoomSnapshot?>,
          _isc.getType<_iut5ah7w.RoomStatus?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_im47g8mw.PlayerSummary>>,
          _isc.getType<List<_izprtszv.ClueView>>,
          _isc.getType<List<_iqc8hfvq.MissionSummary>>,
          _isc.getType<List<_i4i4ggv4.ClueView>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_iyis12da.AssignedClue?>()) {
      return (data != null ? _iyis12da.AssignedClue.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izprtszv.ClueView?>()) {
      return (data != null ? _izprtszv.ClueView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ij9ms74z.GameException?>()) {
      return (data != null ? _ij9ms74z.GameException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir7xvwjm.GameRoom?>()) {
      return (data != null ? _ir7xvwjm.GameRoom.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijm0tnra.JoinRoomResponse?>()) {
      return (data != null ? _ijm0tnra.JoinRoomResponse.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idnag595.Mission?>()) {
      return (data != null ? _idnag595.Mission.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i4p3apzg.MissionClue?>()) {
      return (data != null ? _i4p3apzg.MissionClue.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8xsqils.MissionSummary?>()) {
      return (data != null ? _i8xsqils.MissionSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_im47g8mw.PlayerSummary?>()) {
      return (data != null ? _im47g8mw.PlayerSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_isuupteo.RoomPlayer?>()) {
      return (data != null ? _isuupteo.RoomPlayer.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_im4jyw1y.RoomSnapshot?>()) {
      return (data != null ? _im4jyw1y.RoomSnapshot.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iut5ah7w.RoomStatus?>()) {
      return (data != null ? _iut5ah7w.RoomStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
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
    if (t == List<_iqc8hfvq.MissionSummary>) {
      return (data as List)
              .map((e) => deserialize<_iqc8hfvq.MissionSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_i4i4ggv4.ClueView>) {
      return (data as List)
              .map((e) => deserialize<_i4i4ggv4.ClueView>(e))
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('mindmesh', this);
    _iacc.Protocol().registerHostProtocol('mindmesh', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
