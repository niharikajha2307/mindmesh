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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import '../game/room_status.dart' as _ir0hoo7j;

abstract class GameRoom
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isCorrect']),
      finishedAt: jsonSerialization['finishedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['finishedAt']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = GameRoomTable();

  static const db = GameRoomRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [GameRoom]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GameRoom copyWith({
    int? id,
    String? code,
    int? missionId,
    _ir0hoo7j.RoomStatus? status,
    int? hostPlayerId,
    int? currentRound,
    int? selectedOptionIndex,
    bool? isCorrect,
    DateTime? finishedAt = const _is.$UndefinedDateTime(),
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

  static GameRoomInclude include() {
    return GameRoomInclude._();
  }

  static GameRoomIncludeList includeList({
    _is.WhereExpressionBuilder<GameRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GameRoomTable>? orderBy,
    _is.OrderByListBuilder<GameRoomTable>? orderByList,
    GameRoomInclude? include,
  }) {
    return GameRoomIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GameRoom.t),
      orderByList: orderByList?.call(GameRoom.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
    DateTime? finishedAt = const _is.$UndefinedDateTime(),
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
      finishedAt: finishedAt is _is.UndefinedSentinel
          ? this.finishedAt
          : finishedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class GameRoomUpdateTable extends _is.UpdateTable<GameRoomTable> {
  GameRoomUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<int, int> missionId(int value) => _is.ColumnValue(
    table.missionId,
    value,
  );

  _is.ColumnValue<_ir0hoo7j.RoomStatus, _ir0hoo7j.RoomStatus> status(
    _ir0hoo7j.RoomStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> hostPlayerId(int? value) => _is.ColumnValue(
    table.hostPlayerId,
    value,
  );

  _is.ColumnValue<int, int> currentRound(int value) => _is.ColumnValue(
    table.currentRound,
    value,
  );

  _is.ColumnValue<int, int> selectedOptionIndex(int? value) => _is.ColumnValue(
    table.selectedOptionIndex,
    value,
  );

  _is.ColumnValue<bool, bool> isCorrect(bool? value) => _is.ColumnValue(
    table.isCorrect,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> finishedAt(DateTime? value) =>
      _is.ColumnValue(
        table.finishedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class GameRoomTable extends _is.Table<int?> {
  GameRoomTable({super.tableRelation}) : super(tableName: 'game_room') {
    updateTable = GameRoomUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    missionId = _is.ColumnInt(
      'missionId',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    hostPlayerId = _is.ColumnInt(
      'hostPlayerId',
      this,
    );
    currentRound = _is.ColumnInt(
      'currentRound',
      this,
      hasDefault: true,
    );
    selectedOptionIndex = _is.ColumnInt(
      'selectedOptionIndex',
      this,
    );
    isCorrect = _is.ColumnBool(
      'isCorrect',
      this,
    );
    finishedAt = _is.ColumnDateTime(
      'finishedAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final GameRoomUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnInt missionId;

  late final _is.ColumnEnum<_ir0hoo7j.RoomStatus> status;

  late final _is.ColumnInt hostPlayerId;

  late final _is.ColumnInt currentRound;

  late final _is.ColumnInt selectedOptionIndex;

  late final _is.ColumnBool isCorrect;

  late final _is.ColumnDateTime finishedAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    missionId,
    status,
    hostPlayerId,
    currentRound,
    selectedOptionIndex,
    isCorrect,
    finishedAt,
    createdAt,
  ];
}

class GameRoomInclude extends _is.IncludeObject {
  GameRoomInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => GameRoom.t;
}

class GameRoomIncludeList extends _is.IncludeList {
  GameRoomIncludeList._({
    _is.WhereExpressionBuilder<GameRoomTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GameRoom.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => GameRoom.t;
}

class GameRoomRepository {
  const GameRoomRepository._();

  /// Returns a list of [GameRoom]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<GameRoom>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GameRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GameRoomTable>? orderBy,
    _is.OrderByListBuilder<GameRoomTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<GameRoom>(
      where: where?.call(GameRoom.t),
      orderBy: orderBy?.call(GameRoom.t),
      orderByList: orderByList?.call(GameRoom.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [GameRoom]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `GameRoom.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<GameRoom>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GameRoomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GameRoomTable>? orderBy,
    _is.OrderByListBuilder<GameRoomTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<GameRoom>(
      where: where?.call(GameRoom.t),
      orderBy: orderBy?.call(GameRoom.t),
      orderByList: orderByList?.call(GameRoom.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [GameRoom] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<GameRoom?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GameRoomTable>? where,
    int? offset,
    _is.OrderByBuilder<GameRoomTable>? orderBy,
    _is.OrderByListBuilder<GameRoomTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<GameRoom>(
      where: where?.call(GameRoom.t),
      orderBy: orderBy?.call(GameRoom.t),
      orderByList: orderByList?.call(GameRoom.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [GameRoom] by its [id] or null if no such row exists.
  Future<GameRoom?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<GameRoom>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [GameRoom]s in the list and returns the inserted rows.
  ///
  /// The returned [GameRoom]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GameRoom>> insert(
    _is.DatabaseSession session,
    List<GameRoom> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<GameRoom>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [GameRoom] and returns the inserted row.
  ///
  /// The returned [GameRoom] will have its `id` field set.
  Future<GameRoom> insertRow(
    _is.DatabaseSession session,
    GameRoom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<GameRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [GameRoom]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [GameRoom]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GameRoom>> upsert(
    _is.DatabaseSession session,
    List<GameRoom> rows, {
    required _is.ColumnSelections<GameRoomTable> conflictColumns,
    _is.ColumnSelections<GameRoomTable>? updateColumns,
    _is.WhereExpressionBuilder<GameRoomTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<GameRoom>(
      rows,
      conflictColumns: conflictColumns(GameRoom.t),
      updateColumns: updateColumns?.call(GameRoom.t),
      updateWhere: updateWhere?.call(GameRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [GameRoom] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [GameRoom] will have its `id` field set.
  Future<GameRoom?> upsertRow(
    _is.DatabaseSession session,
    GameRoom row, {
    required _is.ColumnSelections<GameRoomTable> conflictColumns,
    _is.ColumnSelections<GameRoomTable>? updateColumns,
    _is.WhereExpressionBuilder<GameRoomTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<GameRoom>(
      row,
      conflictColumns: conflictColumns(GameRoom.t),
      updateColumns: updateColumns?.call(GameRoom.t),
      updateWhere: updateWhere?.call(GameRoom.t),
      transaction: transaction,
    );
  }

  /// Updates all [GameRoom]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GameRoom>> update(
    _is.DatabaseSession session,
    List<GameRoom> rows, {
    _is.ColumnSelections<GameRoomTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<GameRoom>(
      rows,
      columns: columns?.call(GameRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [GameRoom]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GameRoom> updateRow(
    _is.DatabaseSession session,
    GameRoom row, {
    _is.ColumnSelections<GameRoomTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<GameRoom>(
      row,
      columns: columns?.call(GameRoom.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GameRoom] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GameRoom?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<GameRoomUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<GameRoom>(
      id,
      columnValues: columnValues(GameRoom.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GameRoom]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GameRoom>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GameRoomUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<GameRoomTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GameRoomTable>? orderBy,
    _is.OrderByListBuilder<GameRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<GameRoom>(
      columnValues: columnValues(GameRoom.t.updateTable),
      where: where(GameRoom.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GameRoom.t),
      orderByList: orderByList?.call(GameRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [GameRoom]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GameRoom>> delete(
    _is.DatabaseSession session,
    List<GameRoom> rows, {
    _is.OrderByBuilder<GameRoomTable>? orderBy,
    _is.OrderByListBuilder<GameRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<GameRoom>(
      rows,
      orderBy: orderBy?.call(GameRoom.t),
      orderByList: orderByList?.call(GameRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [GameRoom].
  Future<GameRoom> deleteRow(
    _is.DatabaseSession session,
    GameRoom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GameRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GameRoom>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GameRoomTable> where,
    _is.OrderByBuilder<GameRoomTable>? orderBy,
    _is.OrderByListBuilder<GameRoomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<GameRoom>(
      where: where(GameRoom.t),
      orderBy: orderBy?.call(GameRoom.t),
      orderByList: orderByList?.call(GameRoom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GameRoomTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<GameRoom>(
      where: where?.call(GameRoom.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [GameRoom] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GameRoomTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<GameRoom>(
      where: where(GameRoom.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
