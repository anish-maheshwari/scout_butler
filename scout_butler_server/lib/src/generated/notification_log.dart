/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;
import 'check_result.dart' as _i2;
import 'package:scout_butler_server/src/generated/protocol.dart' as _i3;

abstract class NotificationLog
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  NotificationLog._({
    this.id,
    required this.checkResultId,
    this.checkResult,
    required this.sentTo,
    required this.timestamp,
    required this.channel,
  });

  factory NotificationLog({
    int? id,
    required int checkResultId,
    _i2.CheckResult? checkResult,
    required String sentTo,
    required DateTime timestamp,
    required String channel,
  }) = _NotificationLogImpl;

  factory NotificationLog.fromJson(Map<String, dynamic> jsonSerialization) {
    return NotificationLog(
      id: jsonSerialization['id'] as int?,
      checkResultId: jsonSerialization['checkResultId'] as int,
      checkResult: jsonSerialization['checkResult'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.CheckResult>(
              jsonSerialization['checkResult'],
            ),
      sentTo: jsonSerialization['sentTo'] as String,
      timestamp: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
      channel: jsonSerialization['channel'] as String,
    );
  }

  static final t = NotificationLogTable();

  static const db = NotificationLogRepository._();

  @override
  int? id;

  int checkResultId;

  _i2.CheckResult? checkResult;

  String sentTo;

  DateTime timestamp;

  String channel;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [NotificationLog]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  NotificationLog copyWith({
    int? id,
    int? checkResultId,
    _i2.CheckResult? checkResult,
    String? sentTo,
    DateTime? timestamp,
    String? channel,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationLog',
      if (id != null) 'id': id,
      'checkResultId': checkResultId,
      if (checkResult != null) 'checkResult': checkResult?.toJson(),
      'sentTo': sentTo,
      'timestamp': timestamp.toJson(),
      'channel': channel,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationLog',
      if (id != null) 'id': id,
      'checkResultId': checkResultId,
      if (checkResult != null) 'checkResult': checkResult?.toJsonForProtocol(),
      'sentTo': sentTo,
      'timestamp': timestamp.toJson(),
      'channel': channel,
    };
  }

  static NotificationLogInclude include({_i2.CheckResultInclude? checkResult}) {
    return NotificationLogInclude._(checkResult: checkResult);
  }

  static NotificationLogIncludeList includeList({
    _i1.WhereExpressionBuilder<NotificationLogTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<NotificationLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<NotificationLogTable>? orderByList,
    NotificationLogInclude? include,
  }) {
    return NotificationLogIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NotificationLog.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(NotificationLog.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _NotificationLogImpl extends NotificationLog {
  _NotificationLogImpl({
    int? id,
    required int checkResultId,
    _i2.CheckResult? checkResult,
    required String sentTo,
    required DateTime timestamp,
    required String channel,
  }) : super._(
         id: id,
         checkResultId: checkResultId,
         checkResult: checkResult,
         sentTo: sentTo,
         timestamp: timestamp,
         channel: channel,
       );

  /// Returns a shallow copy of this [NotificationLog]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  NotificationLog copyWith({
    Object? id = _Undefined,
    int? checkResultId,
    Object? checkResult = _Undefined,
    String? sentTo,
    DateTime? timestamp,
    String? channel,
  }) {
    return NotificationLog(
      id: id is int? ? id : this.id,
      checkResultId: checkResultId ?? this.checkResultId,
      checkResult: checkResult is _i2.CheckResult?
          ? checkResult
          : this.checkResult?.copyWith(),
      sentTo: sentTo ?? this.sentTo,
      timestamp: timestamp ?? this.timestamp,
      channel: channel ?? this.channel,
    );
  }
}

class NotificationLogUpdateTable extends _i1.UpdateTable<NotificationLogTable> {
  NotificationLogUpdateTable(super.table);

  _i1.ColumnValue<int, int> checkResultId(int value) => _i1.ColumnValue(
    table.checkResultId,
    value,
  );

  _i1.ColumnValue<String, String> sentTo(String value) => _i1.ColumnValue(
    table.sentTo,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> timestamp(DateTime value) =>
      _i1.ColumnValue(
        table.timestamp,
        value,
      );

  _i1.ColumnValue<String, String> channel(String value) => _i1.ColumnValue(
    table.channel,
    value,
  );
}

class NotificationLogTable extends _i1.Table<int?> {
  NotificationLogTable({super.tableRelation})
    : super(tableName: 'notification_log') {
    updateTable = NotificationLogUpdateTable(this);
    checkResultId = _i1.ColumnInt(
      'checkResultId',
      this,
    );
    sentTo = _i1.ColumnString(
      'sentTo',
      this,
    );
    timestamp = _i1.ColumnDateTime(
      'timestamp',
      this,
    );
    channel = _i1.ColumnString(
      'channel',
      this,
    );
  }

  late final NotificationLogUpdateTable updateTable;

  late final _i1.ColumnInt checkResultId;

  _i2.CheckResultTable? _checkResult;

  late final _i1.ColumnString sentTo;

  late final _i1.ColumnDateTime timestamp;

  late final _i1.ColumnString channel;

  _i2.CheckResultTable get checkResult {
    if (_checkResult != null) return _checkResult!;
    _checkResult = _i1.createRelationTable(
      relationFieldName: 'checkResult',
      field: NotificationLog.t.checkResultId,
      foreignField: _i2.CheckResult.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.CheckResultTable(tableRelation: foreignTableRelation),
    );
    return _checkResult!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    checkResultId,
    sentTo,
    timestamp,
    channel,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'checkResult') {
      return checkResult;
    }
    return null;
  }
}

class NotificationLogInclude extends _i1.IncludeObject {
  NotificationLogInclude._({_i2.CheckResultInclude? checkResult}) {
    _checkResult = checkResult;
  }

  _i2.CheckResultInclude? _checkResult;

  @override
  Map<String, _i1.Include?> get includes => {'checkResult': _checkResult};

  @override
  _i1.Table<int?> get table => NotificationLog.t;
}

class NotificationLogIncludeList extends _i1.IncludeList {
  NotificationLogIncludeList._({
    _i1.WhereExpressionBuilder<NotificationLogTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(NotificationLog.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => NotificationLog.t;
}

class NotificationLogRepository {
  const NotificationLogRepository._();

  final attachRow = const NotificationLogAttachRowRepository._();

  /// Returns a list of [NotificationLog]s matching the given query parameters.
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
  Future<List<NotificationLog>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<NotificationLogTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<NotificationLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<NotificationLogTable>? orderByList,
    _i1.Transaction? transaction,
    NotificationLogInclude? include,
  }) async {
    return session.db.find<NotificationLog>(
      where: where?.call(NotificationLog.t),
      orderBy: orderBy?.call(NotificationLog.t),
      orderByList: orderByList?.call(NotificationLog.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [NotificationLog] matching the given query parameters.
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
  Future<NotificationLog?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<NotificationLogTable>? where,
    int? offset,
    _i1.OrderByBuilder<NotificationLogTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<NotificationLogTable>? orderByList,
    _i1.Transaction? transaction,
    NotificationLogInclude? include,
  }) async {
    return session.db.findFirstRow<NotificationLog>(
      where: where?.call(NotificationLog.t),
      orderBy: orderBy?.call(NotificationLog.t),
      orderByList: orderByList?.call(NotificationLog.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [NotificationLog] by its [id] or null if no such row exists.
  Future<NotificationLog?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    NotificationLogInclude? include,
  }) async {
    return session.db.findById<NotificationLog>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [NotificationLog]s in the list and returns the inserted rows.
  ///
  /// The returned [NotificationLog]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<NotificationLog>> insert(
    _i1.Session session,
    List<NotificationLog> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<NotificationLog>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [NotificationLog] and returns the inserted row.
  ///
  /// The returned [NotificationLog] will have its `id` field set.
  Future<NotificationLog> insertRow(
    _i1.Session session,
    NotificationLog row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<NotificationLog>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [NotificationLog]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<NotificationLog>> update(
    _i1.Session session,
    List<NotificationLog> rows, {
    _i1.ColumnSelections<NotificationLogTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<NotificationLog>(
      rows,
      columns: columns?.call(NotificationLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NotificationLog]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<NotificationLog> updateRow(
    _i1.Session session,
    NotificationLog row, {
    _i1.ColumnSelections<NotificationLogTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<NotificationLog>(
      row,
      columns: columns?.call(NotificationLog.t),
      transaction: transaction,
    );
  }

  /// Updates a single [NotificationLog] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<NotificationLog?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<NotificationLogUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<NotificationLog>(
      id,
      columnValues: columnValues(NotificationLog.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [NotificationLog]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<NotificationLog>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<NotificationLogUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<NotificationLogTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<NotificationLogTable>? orderBy,
    _i1.OrderByListBuilder<NotificationLogTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<NotificationLog>(
      columnValues: columnValues(NotificationLog.t.updateTable),
      where: where(NotificationLog.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(NotificationLog.t),
      orderByList: orderByList?.call(NotificationLog.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [NotificationLog]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<NotificationLog>> delete(
    _i1.Session session,
    List<NotificationLog> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<NotificationLog>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [NotificationLog].
  Future<NotificationLog> deleteRow(
    _i1.Session session,
    NotificationLog row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<NotificationLog>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<NotificationLog>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<NotificationLogTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<NotificationLog>(
      where: where(NotificationLog.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<NotificationLogTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<NotificationLog>(
      where: where?.call(NotificationLog.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class NotificationLogAttachRowRepository {
  const NotificationLogAttachRowRepository._();

  /// Creates a relation between the given [NotificationLog] and [CheckResult]
  /// by setting the [NotificationLog]'s foreign key `checkResultId` to refer to the [CheckResult].
  Future<void> checkResult(
    _i1.Session session,
    NotificationLog notificationLog,
    _i2.CheckResult checkResult, {
    _i1.Transaction? transaction,
  }) async {
    if (notificationLog.id == null) {
      throw ArgumentError.notNull('notificationLog.id');
    }
    if (checkResult.id == null) {
      throw ArgumentError.notNull('checkResult.id');
    }

    var $notificationLog = notificationLog.copyWith(
      checkResultId: checkResult.id,
    );
    await session.db.updateRow<NotificationLog>(
      $notificationLog,
      columns: [NotificationLog.t.checkResultId],
      transaction: transaction,
    );
  }
}
