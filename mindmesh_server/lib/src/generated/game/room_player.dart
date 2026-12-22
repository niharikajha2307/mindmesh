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

abstract class RoomPlayer
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RoomPlayer._({
    this.id,
    required this.roomId,
    required this.nickname,
    this.token,
    bool? isHost,
    DateTime? joinedAt,
  }) : isHost = isHost ?? false,
       joinedAt = joinedAt ?? DateTime.now();

  factory RoomPlayer({
    int? id,
    required int roomId,
    required String nickname,
    String? token,
    bool? isHost,
    DateTime? joinedAt,
  }) = _RoomPlayerImpl;

  factory RoomPlayer.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomPlayer(
      id: jsonSerialization['id'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      nickname: jsonSerialization['nickname'] as String,
      token: jsonSerialization['token'] as String?,
      isHost: jsonSerialization['isHost'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isHost']),
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
    );
  }

  static final t = RoomPlayerTable();

  static const db = RoomPlayerRepository._();

  @override
  int? id;

  int roomId;

  String nickname;

  String? token;

  bool isHost;

  DateTime joinedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RoomPlayer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoomPlayer copyWith({
    int? id,
    int? roomId,
    String? nickname,
    String? token,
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
      if (token != null) 'token': token,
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

  static RoomPlayerInclude include() {
    return RoomPlayerInclude._();
  }

  static RoomPlayerIncludeList includeList({
    _is.WhereExpressionBuilder<RoomPlayerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomPlayerTable>? orderBy,
    _is.OrderByListBuilder<RoomPlayerTable>? orderByList,
    RoomPlayerInclude? include,
  }) {
    return RoomPlayerIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoomPlayer.t),
      orderByList: orderByList?.call(RoomPlayer.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomPlayerImpl extends RoomPlayer {
  _RoomPlayerImpl({
    int? id,
    required int roomId,
    required String nickname,
    String? token,
    bool? isHost,
    DateTime? joinedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         nickname: nickname,
         token: token,
         isHost: isHost,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [RoomPlayer]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoomPlayer copyWith({
    Object? id = _Undefined,
    int? roomId,
    String? nickname,
    Object? token = _Undefined,
    bool? isHost,
    DateTime? joinedAt,
  }) {
    return RoomPlayer(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      nickname: nickname ?? this.nickname,
      token: token is String? ? token : this.token,
      isHost: isHost ?? this.isHost,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}

class RoomPlayerUpdateTable extends _is.UpdateTable<RoomPlayerTable> {
  RoomPlayerUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<String, String> nickname(String value) => _is.ColumnValue(
    table.nickname,
    value,
  );

  _is.ColumnValue<String, String> token(String? value) => _is.ColumnValue(
    table.token,
    value,
  );

  _is.ColumnValue<bool, bool> isHost(bool value) => _is.ColumnValue(
    table.isHost,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _is.ColumnValue(
        table.joinedAt,
        value,
      );
}

class RoomPlayerTable extends _is.Table<int?> {
  RoomPlayerTable({super.tableRelation}) : super(tableName: 'room_player') {
    updateTable = RoomPlayerUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    nickname = _is.ColumnString(
      'nickname',
      this,
    );
    token = _is.ColumnString(
      'token',
      this,
    );
    isHost = _is.ColumnBool(
      'isHost',
      this,
      hasDefault: true,
    );
    joinedAt = _is.ColumnDateTime(
      'joinedAt',
      this,
      hasDefault: true,
    );
  }

  late final RoomPlayerUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnString nickname;

  late final _is.ColumnString token;

  late final _is.ColumnBool isHost;

  late final _is.ColumnDateTime joinedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    nickname,
    token,
    isHost,
    joinedAt,
  ];
}

class RoomPlayerInclude extends _is.IncludeObject {
  RoomPlayerInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RoomPlayer.t;
}

class RoomPlayerIncludeList extends _is.IncludeList {
  RoomPlayerIncludeList._({
    _is.WhereExpressionBuilder<RoomPlayerTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RoomPlayer.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RoomPlayer.t;
}

class RoomPlayerRepository {
  const RoomPlayerRepository._();

  /// Returns a list of [RoomPlayer]s matching the given query parameters.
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
  Future<List<RoomPlayer>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomPlayerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomPlayerTable>? orderBy,
    _is.OrderByListBuilder<RoomPlayerTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RoomPlayer>(
      where: where?.call(RoomPlayer.t),
      orderBy: orderBy?.call(RoomPlayer.t),
      orderByList: orderByList?.call(RoomPlayer.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RoomPlayer]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RoomPlayer.t`.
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
  _ida.Stream<List<RoomPlayer>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomPlayerTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomPlayerTable>? orderBy,
    _is.OrderByListBuilder<RoomPlayerTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RoomPlayer>(
      where: where?.call(RoomPlayer.t),
      orderBy: orderBy?.call(RoomPlayer.t),
      orderByList: orderByList?.call(RoomPlayer.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RoomPlayer] matching the given query parameters.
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
  Future<RoomPlayer?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomPlayerTable>? where,
    int? offset,
    _is.OrderByBuilder<RoomPlayerTable>? orderBy,
    _is.OrderByListBuilder<RoomPlayerTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RoomPlayer>(
      where: where?.call(RoomPlayer.t),
      orderBy: orderBy?.call(RoomPlayer.t),
      orderByList: orderByList?.call(RoomPlayer.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RoomPlayer] by its [id] or null if no such row exists.
  Future<RoomPlayer?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RoomPlayer>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RoomPlayer]s in the list and returns the inserted rows.
  ///
  /// The returned [RoomPlayer]s will have their `id` fields set.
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
  Future<List<RoomPlayer>> insert(
    _is.DatabaseSession session,
    List<RoomPlayer> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RoomPlayer>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RoomPlayer] and returns the inserted row.
  ///
  /// The returned [RoomPlayer] will have its `id` field set.
  Future<RoomPlayer> insertRow(
    _is.DatabaseSession session,
    RoomPlayer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RoomPlayer>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RoomPlayer]s in the list and returns the resulting rows.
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
  /// The returned [RoomPlayer]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoomPlayer>> upsert(
    _is.DatabaseSession session,
    List<RoomPlayer> rows, {
    required _is.ColumnSelections<RoomPlayerTable> conflictColumns,
    _is.ColumnSelections<RoomPlayerTable>? updateColumns,
    _is.WhereExpressionBuilder<RoomPlayerTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RoomPlayer>(
      rows,
      conflictColumns: conflictColumns(RoomPlayer.t),
      updateColumns: updateColumns?.call(RoomPlayer.t),
      updateWhere: updateWhere?.call(RoomPlayer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RoomPlayer] and returns the resulting row.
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
  /// The returned [RoomPlayer] will have its `id` field set.
  Future<RoomPlayer?> upsertRow(
    _is.DatabaseSession session,
    RoomPlayer row, {
    required _is.ColumnSelections<RoomPlayerTable> conflictColumns,
    _is.ColumnSelections<RoomPlayerTable>? updateColumns,
    _is.WhereExpressionBuilder<RoomPlayerTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RoomPlayer>(
      row,
      conflictColumns: conflictColumns(RoomPlayer.t),
      updateColumns: updateColumns?.call(RoomPlayer.t),
      updateWhere: updateWhere?.call(RoomPlayer.t),
      transaction: transaction,
    );
  }

  /// Updates all [RoomPlayer]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoomPlayer>> update(
    _is.DatabaseSession session,
    List<RoomPlayer> rows, {
    _is.ColumnSelections<RoomPlayerTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RoomPlayer>(
      rows,
      columns: columns?.call(RoomPlayer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RoomPlayer]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RoomPlayer> updateRow(
    _is.DatabaseSession session,
    RoomPlayer row, {
    _is.ColumnSelections<RoomPlayerTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RoomPlayer>(
      row,
      columns: columns?.call(RoomPlayer.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoomPlayer] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RoomPlayer?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RoomPlayerUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RoomPlayer>(
      id,
      columnValues: columnValues(RoomPlayer.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RoomPlayer]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoomPlayer>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RoomPlayerUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RoomPlayerTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoomPlayerTable>? orderBy,
    _is.OrderByListBuilder<RoomPlayerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RoomPlayer>(
      columnValues: columnValues(RoomPlayer.t.updateTable),
      where: where(RoomPlayer.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoomPlayer.t),
      orderByList: orderByList?.call(RoomPlayer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RoomPlayer]s in the list and returns the deleted rows.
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
  Future<List<RoomPlayer>> delete(
    _is.DatabaseSession session,
    List<RoomPlayer> rows, {
    _is.OrderByBuilder<RoomPlayerTable>? orderBy,
    _is.OrderByListBuilder<RoomPlayerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RoomPlayer>(
      rows,
      orderBy: orderBy?.call(RoomPlayer.t),
      orderByList: orderByList?.call(RoomPlayer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RoomPlayer].
  Future<RoomPlayer> deleteRow(
    _is.DatabaseSession session,
    RoomPlayer row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RoomPlayer>(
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
  Future<List<RoomPlayer>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoomPlayerTable> where,
    _is.OrderByBuilder<RoomPlayerTable>? orderBy,
    _is.OrderByListBuilder<RoomPlayerTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RoomPlayer>(
      where: where(RoomPlayer.t),
      orderBy: orderBy?.call(RoomPlayer.t),
      orderByList: orderByList?.call(RoomPlayer.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoomPlayerTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RoomPlayer>(
      where: where?.call(RoomPlayer.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RoomPlayer] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoomPlayerTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RoomPlayer>(
      where: where(RoomPlayer.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
