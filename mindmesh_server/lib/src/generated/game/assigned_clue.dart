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

abstract class AssignedClue
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isShared']),
      sharedAt: jsonSerialization['sharedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['sharedAt']),
    );
  }

  static final t = AssignedClueTable();

  static const db = AssignedClueRepository._();

  @override
  int? id;

  int roomId;

  int clueId;

  int slotNumber;

  int assignedPlayerId;

  bool isShared;

  DateTime? sharedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AssignedClue]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AssignedClue copyWith({
    int? id,
    int? roomId,
    int? clueId,
    int? slotNumber,
    int? assignedPlayerId,
    bool? isShared,
    DateTime? sharedAt = const _is.$UndefinedDateTime(),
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

  static AssignedClueInclude include() {
    return AssignedClueInclude._();
  }

  static AssignedClueIncludeList includeList({
    _is.WhereExpressionBuilder<AssignedClueTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssignedClueTable>? orderBy,
    _is.OrderByListBuilder<AssignedClueTable>? orderByList,
    AssignedClueInclude? include,
  }) {
    return AssignedClueIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssignedClue.t),
      orderByList: orderByList?.call(AssignedClue.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
  @override
  AssignedClue copyWith({
    Object? id = _Undefined,
    int? roomId,
    int? clueId,
    int? slotNumber,
    int? assignedPlayerId,
    bool? isShared,
    DateTime? sharedAt = const _is.$UndefinedDateTime(),
  }) {
    return AssignedClue(
      id: id is int? ? id : this.id,
      roomId: roomId ?? this.roomId,
      clueId: clueId ?? this.clueId,
      slotNumber: slotNumber ?? this.slotNumber,
      assignedPlayerId: assignedPlayerId ?? this.assignedPlayerId,
      isShared: isShared ?? this.isShared,
      sharedAt: sharedAt is _is.UndefinedSentinel ? this.sharedAt : sharedAt,
    );
  }
}

class AssignedClueUpdateTable extends _is.UpdateTable<AssignedClueTable> {
  AssignedClueUpdateTable(super.table);

  _is.ColumnValue<int, int> roomId(int value) => _is.ColumnValue(
    table.roomId,
    value,
  );

  _is.ColumnValue<int, int> clueId(int value) => _is.ColumnValue(
    table.clueId,
    value,
  );

  _is.ColumnValue<int, int> slotNumber(int value) => _is.ColumnValue(
    table.slotNumber,
    value,
  );

  _is.ColumnValue<int, int> assignedPlayerId(int value) => _is.ColumnValue(
    table.assignedPlayerId,
    value,
  );

  _is.ColumnValue<bool, bool> isShared(bool value) => _is.ColumnValue(
    table.isShared,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> sharedAt(DateTime? value) =>
      _is.ColumnValue(
        table.sharedAt,
        value,
      );
}

class AssignedClueTable extends _is.Table<int?> {
  AssignedClueTable({super.tableRelation}) : super(tableName: 'assigned_clue') {
    updateTable = AssignedClueUpdateTable(this);
    roomId = _is.ColumnInt(
      'roomId',
      this,
    );
    clueId = _is.ColumnInt(
      'clueId',
      this,
    );
    slotNumber = _is.ColumnInt(
      'slotNumber',
      this,
    );
    assignedPlayerId = _is.ColumnInt(
      'assignedPlayerId',
      this,
    );
    isShared = _is.ColumnBool(
      'isShared',
      this,
      hasDefault: true,
    );
    sharedAt = _is.ColumnDateTime(
      'sharedAt',
      this,
    );
  }

  late final AssignedClueUpdateTable updateTable;

  late final _is.ColumnInt roomId;

  late final _is.ColumnInt clueId;

  late final _is.ColumnInt slotNumber;

  late final _is.ColumnInt assignedPlayerId;

  late final _is.ColumnBool isShared;

  late final _is.ColumnDateTime sharedAt;

  @override
  List<_is.Column> get columns => [
    id,
    roomId,
    clueId,
    slotNumber,
    assignedPlayerId,
    isShared,
    sharedAt,
  ];
}

class AssignedClueInclude extends _is.IncludeObject {
  AssignedClueInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AssignedClue.t;
}

class AssignedClueIncludeList extends _is.IncludeList {
  AssignedClueIncludeList._({
    _is.WhereExpressionBuilder<AssignedClueTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AssignedClue.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AssignedClue.t;
}

class AssignedClueRepository {
  const AssignedClueRepository._();

  /// Returns a list of [AssignedClue]s matching the given query parameters.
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
  Future<List<AssignedClue>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssignedClueTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssignedClueTable>? orderBy,
    _is.OrderByListBuilder<AssignedClueTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AssignedClue>(
      where: where?.call(AssignedClue.t),
      orderBy: orderBy?.call(AssignedClue.t),
      orderByList: orderByList?.call(AssignedClue.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AssignedClue]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AssignedClue.t`.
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
  _ida.Stream<List<AssignedClue>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssignedClueTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssignedClueTable>? orderBy,
    _is.OrderByListBuilder<AssignedClueTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AssignedClue>(
      where: where?.call(AssignedClue.t),
      orderBy: orderBy?.call(AssignedClue.t),
      orderByList: orderByList?.call(AssignedClue.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AssignedClue] matching the given query parameters.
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
  Future<AssignedClue?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssignedClueTable>? where,
    int? offset,
    _is.OrderByBuilder<AssignedClueTable>? orderBy,
    _is.OrderByListBuilder<AssignedClueTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AssignedClue>(
      where: where?.call(AssignedClue.t),
      orderBy: orderBy?.call(AssignedClue.t),
      orderByList: orderByList?.call(AssignedClue.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AssignedClue] by its [id] or null if no such row exists.
  Future<AssignedClue?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AssignedClue>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AssignedClue]s in the list and returns the inserted rows.
  ///
  /// The returned [AssignedClue]s will have their `id` fields set.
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
  Future<List<AssignedClue>> insert(
    _is.DatabaseSession session,
    List<AssignedClue> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AssignedClue>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AssignedClue] and returns the inserted row.
  ///
  /// The returned [AssignedClue] will have its `id` field set.
  Future<AssignedClue> insertRow(
    _is.DatabaseSession session,
    AssignedClue row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AssignedClue>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AssignedClue]s in the list and returns the resulting rows.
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
  /// The returned [AssignedClue]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssignedClue>> upsert(
    _is.DatabaseSession session,
    List<AssignedClue> rows, {
    required _is.ColumnSelections<AssignedClueTable> conflictColumns,
    _is.ColumnSelections<AssignedClueTable>? updateColumns,
    _is.WhereExpressionBuilder<AssignedClueTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AssignedClue>(
      rows,
      conflictColumns: conflictColumns(AssignedClue.t),
      updateColumns: updateColumns?.call(AssignedClue.t),
      updateWhere: updateWhere?.call(AssignedClue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AssignedClue] and returns the resulting row.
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
  /// The returned [AssignedClue] will have its `id` field set.
  Future<AssignedClue?> upsertRow(
    _is.DatabaseSession session,
    AssignedClue row, {
    required _is.ColumnSelections<AssignedClueTable> conflictColumns,
    _is.ColumnSelections<AssignedClueTable>? updateColumns,
    _is.WhereExpressionBuilder<AssignedClueTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AssignedClue>(
      row,
      conflictColumns: conflictColumns(AssignedClue.t),
      updateColumns: updateColumns?.call(AssignedClue.t),
      updateWhere: updateWhere?.call(AssignedClue.t),
      transaction: transaction,
    );
  }

  /// Updates all [AssignedClue]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssignedClue>> update(
    _is.DatabaseSession session,
    List<AssignedClue> rows, {
    _is.ColumnSelections<AssignedClueTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AssignedClue>(
      rows,
      columns: columns?.call(AssignedClue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AssignedClue]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AssignedClue> updateRow(
    _is.DatabaseSession session,
    AssignedClue row, {
    _is.ColumnSelections<AssignedClueTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AssignedClue>(
      row,
      columns: columns?.call(AssignedClue.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AssignedClue] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AssignedClue?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AssignedClueUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AssignedClue>(
      id,
      columnValues: columnValues(AssignedClue.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AssignedClue]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AssignedClue>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AssignedClueUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AssignedClueTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AssignedClueTable>? orderBy,
    _is.OrderByListBuilder<AssignedClueTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AssignedClue>(
      columnValues: columnValues(AssignedClue.t.updateTable),
      where: where(AssignedClue.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AssignedClue.t),
      orderByList: orderByList?.call(AssignedClue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AssignedClue]s in the list and returns the deleted rows.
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
  Future<List<AssignedClue>> delete(
    _is.DatabaseSession session,
    List<AssignedClue> rows, {
    _is.OrderByBuilder<AssignedClueTable>? orderBy,
    _is.OrderByListBuilder<AssignedClueTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AssignedClue>(
      rows,
      orderBy: orderBy?.call(AssignedClue.t),
      orderByList: orderByList?.call(AssignedClue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AssignedClue].
  Future<AssignedClue> deleteRow(
    _is.DatabaseSession session,
    AssignedClue row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AssignedClue>(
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
  Future<List<AssignedClue>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AssignedClueTable> where,
    _is.OrderByBuilder<AssignedClueTable>? orderBy,
    _is.OrderByListBuilder<AssignedClueTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AssignedClue>(
      where: where(AssignedClue.t),
      orderBy: orderBy?.call(AssignedClue.t),
      orderByList: orderByList?.call(AssignedClue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AssignedClueTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AssignedClue>(
      where: where?.call(AssignedClue.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AssignedClue] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AssignedClueTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AssignedClue>(
      where: where(AssignedClue.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
