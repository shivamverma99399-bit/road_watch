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

/// A road problem report submitted by a citizen.
abstract class RoadReport
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RoadReport._({
    this.id,
    required this.category,
    required this.locality,
    required this.description,
    required this.status,
    required this.createdAt,
  });

  factory RoadReport({
    int? id,
    required String category,
    required String locality,
    required String description,
    required String status,
    required DateTime createdAt,
  }) = _RoadReportImpl;

  factory RoadReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoadReport(
      id: jsonSerialization['id'] as int?,
      category: jsonSerialization['category'] as String,
      locality: jsonSerialization['locality'] as String,
      description: jsonSerialization['description'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RoadReportTable();

  static const db = RoadReportRepository._();

  @override
  int? id;

  /// Category of the road issue (e.g., Pothole, Broken Road).
  String category;

  /// Locality or area name where the issue is located.
  String locality;

  /// Short description of the road problem.
  String description;

  /// Current status of the report (defaults to "Reported").
  String status;

  /// Timestamp when the report was submitted.
  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RoadReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoadReport copyWith({
    int? id,
    String? category,
    String? locality,
    String? description,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoadReport',
      if (id != null) 'id': id,
      'category': category,
      'locality': locality,
      'description': description,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoadReport',
      if (id != null) 'id': id,
      'category': category,
      'locality': locality,
      'description': description,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  static RoadReportInclude include() {
    return RoadReportInclude._();
  }

  static RoadReportIncludeList includeList({
    _is.WhereExpressionBuilder<RoadReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadReportTable>? orderBy,
    _is.OrderByListBuilder<RoadReportTable>? orderByList,
    RoadReportInclude? include,
  }) {
    return RoadReportIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoadReport.t),
      orderByList: orderByList?.call(RoadReport.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoadReportImpl extends RoadReport {
  _RoadReportImpl({
    int? id,
    required String category,
    required String locality,
    required String description,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         category: category,
         locality: locality,
         description: description,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RoadReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoadReport copyWith({
    Object? id = _Undefined,
    String? category,
    String? locality,
    String? description,
    String? status,
    DateTime? createdAt,
  }) {
    return RoadReport(
      id: id is int? ? id : this.id,
      category: category ?? this.category,
      locality: locality ?? this.locality,
      description: description ?? this.description,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RoadReportUpdateTable extends _is.UpdateTable<RoadReportTable> {
  RoadReportUpdateTable(super.table);

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> locality(String value) => _is.ColumnValue(
    table.locality,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RoadReportTable extends _is.Table<int?> {
  RoadReportTable({super.tableRelation}) : super(tableName: 'road_report') {
    updateTable = RoadReportUpdateTable(this);
    category = _is.ColumnString(
      'category',
      this,
    );
    locality = _is.ColumnString(
      'locality',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RoadReportUpdateTable updateTable;

  /// Category of the road issue (e.g., Pothole, Broken Road).
  late final _is.ColumnString category;

  /// Locality or area name where the issue is located.
  late final _is.ColumnString locality;

  /// Short description of the road problem.
  late final _is.ColumnString description;

  /// Current status of the report (defaults to "Reported").
  late final _is.ColumnString status;

  /// Timestamp when the report was submitted.
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    category,
    locality,
    description,
    status,
    createdAt,
  ];
}

class RoadReportInclude extends _is.IncludeObject {
  RoadReportInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RoadReport.t;
}

class RoadReportIncludeList extends _is.IncludeList {
  RoadReportIncludeList._({
    _is.WhereExpressionBuilder<RoadReportTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RoadReport.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RoadReport.t;
}

class RoadReportRepository {
  const RoadReportRepository._();

  /// Returns a list of [RoadReport]s matching the given query parameters.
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
  Future<List<RoadReport>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadReportTable>? orderBy,
    _is.OrderByListBuilder<RoadReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RoadReport>(
      where: where?.call(RoadReport.t),
      orderBy: orderBy?.call(RoadReport.t),
      orderByList: orderByList?.call(RoadReport.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RoadReport]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RoadReport.t`.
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
  _ida.Stream<List<RoadReport>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadReportTable>? orderBy,
    _is.OrderByListBuilder<RoadReportTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RoadReport>(
      where: where?.call(RoadReport.t),
      orderBy: orderBy?.call(RoadReport.t),
      orderByList: orderByList?.call(RoadReport.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RoadReport] matching the given query parameters.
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
  Future<RoadReport?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadReportTable>? where,
    int? offset,
    _is.OrderByBuilder<RoadReportTable>? orderBy,
    _is.OrderByListBuilder<RoadReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RoadReport>(
      where: where?.call(RoadReport.t),
      orderBy: orderBy?.call(RoadReport.t),
      orderByList: orderByList?.call(RoadReport.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RoadReport] by its [id] or null if no such row exists.
  Future<RoadReport?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RoadReport>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RoadReport]s in the list and returns the inserted rows.
  ///
  /// The returned [RoadReport]s will have their `id` fields set.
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
  Future<List<RoadReport>> insert(
    _is.DatabaseSession session,
    List<RoadReport> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RoadReport>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RoadReport] and returns the inserted row.
  ///
  /// The returned [RoadReport] will have its `id` field set.
  Future<RoadReport> insertRow(
    _is.DatabaseSession session,
    RoadReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RoadReport>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RoadReport]s in the list and returns the resulting rows.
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
  /// The returned [RoadReport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadReport>> upsert(
    _is.DatabaseSession session,
    List<RoadReport> rows, {
    required _is.ColumnSelections<RoadReportTable> conflictColumns,
    _is.ColumnSelections<RoadReportTable>? updateColumns,
    _is.WhereExpressionBuilder<RoadReportTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RoadReport>(
      rows,
      conflictColumns: conflictColumns(RoadReport.t),
      updateColumns: updateColumns?.call(RoadReport.t),
      updateWhere: updateWhere?.call(RoadReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RoadReport] and returns the resulting row.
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
  /// The returned [RoadReport] will have its `id` field set.
  Future<RoadReport?> upsertRow(
    _is.DatabaseSession session,
    RoadReport row, {
    required _is.ColumnSelections<RoadReportTable> conflictColumns,
    _is.ColumnSelections<RoadReportTable>? updateColumns,
    _is.WhereExpressionBuilder<RoadReportTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RoadReport>(
      row,
      conflictColumns: conflictColumns(RoadReport.t),
      updateColumns: updateColumns?.call(RoadReport.t),
      updateWhere: updateWhere?.call(RoadReport.t),
      transaction: transaction,
    );
  }

  /// Updates all [RoadReport]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadReport>> update(
    _is.DatabaseSession session,
    List<RoadReport> rows, {
    _is.ColumnSelections<RoadReportTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RoadReport>(
      rows,
      columns: columns?.call(RoadReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RoadReport]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RoadReport> updateRow(
    _is.DatabaseSession session,
    RoadReport row, {
    _is.ColumnSelections<RoadReportTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RoadReport>(
      row,
      columns: columns?.call(RoadReport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoadReport] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RoadReport?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RoadReportUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RoadReport>(
      id,
      columnValues: columnValues(RoadReport.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RoadReport]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoadReport>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RoadReportUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RoadReportTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoadReportTable>? orderBy,
    _is.OrderByListBuilder<RoadReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RoadReport>(
      columnValues: columnValues(RoadReport.t.updateTable),
      where: where(RoadReport.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoadReport.t),
      orderByList: orderByList?.call(RoadReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RoadReport]s in the list and returns the deleted rows.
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
  Future<List<RoadReport>> delete(
    _is.DatabaseSession session,
    List<RoadReport> rows, {
    _is.OrderByBuilder<RoadReportTable>? orderBy,
    _is.OrderByListBuilder<RoadReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RoadReport>(
      rows,
      orderBy: orderBy?.call(RoadReport.t),
      orderByList: orderByList?.call(RoadReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RoadReport].
  Future<RoadReport> deleteRow(
    _is.DatabaseSession session,
    RoadReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RoadReport>(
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
  Future<List<RoadReport>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoadReportTable> where,
    _is.OrderByBuilder<RoadReportTable>? orderBy,
    _is.OrderByListBuilder<RoadReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RoadReport>(
      where: where(RoadReport.t),
      orderBy: orderBy?.call(RoadReport.t),
      orderByList: orderByList?.call(RoadReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoadReportTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RoadReport>(
      where: where?.call(RoadReport.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RoadReport] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoadReportTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RoadReport>(
      where: where(RoadReport.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
