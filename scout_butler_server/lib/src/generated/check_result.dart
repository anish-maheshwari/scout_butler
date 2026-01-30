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
import 'mission.dart' as _i2;
import 'package:scout_butler_server/src/generated/protocol.dart' as _i3;

abstract class CheckResult
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  CheckResult._({
    this.id,
    required this.missionId,
    this.mission,
    required this.timestamp,
    required this.success,
    required this.message,
    this.data,
  });

  factory CheckResult({
    int? id,
    required int missionId,
    _i2.Mission? mission,
    required DateTime timestamp,
    required bool success,
    required String message,
    String? data,
  }) = _CheckResultImpl;

  factory CheckResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return CheckResult(
      id: jsonSerialization['id'] as int?,
      missionId: jsonSerialization['missionId'] as int,
      mission: jsonSerialization['mission'] == null
          ? null
          : _i3.Protocol().deserialize<_i2.Mission>(
              jsonSerialization['mission'],
            ),
      timestamp: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
      success: jsonSerialization['success'] as bool,
      message: jsonSerialization['message'] as String,
      data: jsonSerialization['data'] as String?,
    );
  }

  static final t = CheckResultTable();

  static const db = CheckResultRepository._();

  @override
  int? id;

  int missionId;

  _i2.Mission? mission;

  DateTime timestamp;

  bool success;

  String message;

  String? data;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [CheckResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CheckResult copyWith({
    int? id,
    int? missionId,
    _i2.Mission? mission,
    DateTime? timestamp,
    bool? success,
    String? message,
    String? data,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CheckResult',
      if (id != null) 'id': id,
      'missionId': missionId,
      if (mission != null) 'mission': mission?.toJson(),
      'timestamp': timestamp.toJson(),
      'success': success,
      'message': message,
      if (data != null) 'data': data,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CheckResult',
      if (id != null) 'id': id,
      'missionId': missionId,
      if (mission != null) 'mission': mission?.toJsonForProtocol(),
      'timestamp': timestamp.toJson(),
      'success': success,
      'message': message,
      if (data != null) 'data': data,
    };
  }

  static CheckResultInclude include({_i2.MissionInclude? mission}) {
    return CheckResultInclude._(mission: mission);
  }

  static CheckResultIncludeList includeList({
    _i1.WhereExpressionBuilder<CheckResultTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CheckResultTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CheckResultTable>? orderByList,
    CheckResultInclude? include,
  }) {
    return CheckResultIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CheckResult.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(CheckResult.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CheckResultImpl extends CheckResult {
  _CheckResultImpl({
    int? id,
    required int missionId,
    _i2.Mission? mission,
    required DateTime timestamp,
    required bool success,
    required String message,
    String? data,
  }) : super._(
         id: id,
         missionId: missionId,
         mission: mission,
         timestamp: timestamp,
         success: success,
         message: message,
         data: data,
       );

  /// Returns a shallow copy of this [CheckResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CheckResult copyWith({
    Object? id = _Undefined,
    int? missionId,
    Object? mission = _Undefined,
    DateTime? timestamp,
    bool? success,
    String? message,
    Object? data = _Undefined,
  }) {
    return CheckResult(
      id: id is int? ? id : this.id,
      missionId: missionId ?? this.missionId,
      mission: mission is _i2.Mission? ? mission : this.mission?.copyWith(),
      timestamp: timestamp ?? this.timestamp,
      success: success ?? this.success,
      message: message ?? this.message,
      data: data is String? ? data : this.data,
    );
  }
}

class CheckResultUpdateTable extends _i1.UpdateTable<CheckResultTable> {
  CheckResultUpdateTable(super.table);

  _i1.ColumnValue<int, int> missionId(int value) => _i1.ColumnValue(
    table.missionId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> timestamp(DateTime value) =>
      _i1.ColumnValue(
        table.timestamp,
        value,
      );

  _i1.ColumnValue<bool, bool> success(bool value) => _i1.ColumnValue(
    table.success,
    value,
  );

  _i1.ColumnValue<String, String> message(String value) => _i1.ColumnValue(
    table.message,
    value,
  );

  _i1.ColumnValue<String, String> data(String? value) => _i1.ColumnValue(
    table.data,
    value,
  );
}

class CheckResultTable extends _i1.Table<int?> {
  CheckResultTable({super.tableRelation}) : super(tableName: 'check_result') {
    updateTable = CheckResultUpdateTable(this);
    missionId = _i1.ColumnInt(
      'missionId',
      this,
    );
    timestamp = _i1.ColumnDateTime(
      'timestamp',
      this,
    );
    success = _i1.ColumnBool(
      'success',
      this,
    );
    message = _i1.ColumnString(
      'message',
      this,
    );
    data = _i1.ColumnString(
      'data',
      this,
    );
  }

  late final CheckResultUpdateTable updateTable;

  late final _i1.ColumnInt missionId;

  _i2.MissionTable? _mission;

  late final _i1.ColumnDateTime timestamp;

  late final _i1.ColumnBool success;

  late final _i1.ColumnString message;

  late final _i1.ColumnString data;

  _i2.MissionTable get mission {
    if (_mission != null) return _mission!;
    _mission = _i1.createRelationTable(
      relationFieldName: 'mission',
      field: CheckResult.t.missionId,
      foreignField: _i2.Mission.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.MissionTable(tableRelation: foreignTableRelation),
    );
    return _mission!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    missionId,
    timestamp,
    success,
    message,
    data,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'mission') {
      return mission;
    }
    return null;
  }
}

class CheckResultInclude extends _i1.IncludeObject {
  CheckResultInclude._({_i2.MissionInclude? mission}) {
    _mission = mission;
  }

  _i2.MissionInclude? _mission;

  @override
  Map<String, _i1.Include?> get includes => {'mission': _mission};

  @override
  _i1.Table<int?> get table => CheckResult.t;
}

class CheckResultIncludeList extends _i1.IncludeList {
  CheckResultIncludeList._({
    _i1.WhereExpressionBuilder<CheckResultTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CheckResult.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => CheckResult.t;
}

class CheckResultRepository {
  const CheckResultRepository._();

  final attachRow = const CheckResultAttachRowRepository._();

  /// Returns a list of [CheckResult]s matching the given query parameters.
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
  Future<List<CheckResult>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CheckResultTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CheckResultTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CheckResultTable>? orderByList,
    _i1.Transaction? transaction,
    CheckResultInclude? include,
  }) async {
    return session.db.find<CheckResult>(
      where: where?.call(CheckResult.t),
      orderBy: orderBy?.call(CheckResult.t),
      orderByList: orderByList?.call(CheckResult.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [CheckResult] matching the given query parameters.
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
  Future<CheckResult?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CheckResultTable>? where,
    int? offset,
    _i1.OrderByBuilder<CheckResultTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CheckResultTable>? orderByList,
    _i1.Transaction? transaction,
    CheckResultInclude? include,
  }) async {
    return session.db.findFirstRow<CheckResult>(
      where: where?.call(CheckResult.t),
      orderBy: orderBy?.call(CheckResult.t),
      orderByList: orderByList?.call(CheckResult.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [CheckResult] by its [id] or null if no such row exists.
  Future<CheckResult?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    CheckResultInclude? include,
  }) async {
    return session.db.findById<CheckResult>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [CheckResult]s in the list and returns the inserted rows.
  ///
  /// The returned [CheckResult]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<CheckResult>> insert(
    _i1.Session session,
    List<CheckResult> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<CheckResult>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [CheckResult] and returns the inserted row.
  ///
  /// The returned [CheckResult] will have its `id` field set.
  Future<CheckResult> insertRow(
    _i1.Session session,
    CheckResult row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<CheckResult>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [CheckResult]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<CheckResult>> update(
    _i1.Session session,
    List<CheckResult> rows, {
    _i1.ColumnSelections<CheckResultTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<CheckResult>(
      rows,
      columns: columns?.call(CheckResult.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CheckResult]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CheckResult> updateRow(
    _i1.Session session,
    CheckResult row, {
    _i1.ColumnSelections<CheckResultTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<CheckResult>(
      row,
      columns: columns?.call(CheckResult.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CheckResult] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CheckResult?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<CheckResultUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<CheckResult>(
      id,
      columnValues: columnValues(CheckResult.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CheckResult]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<CheckResult>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<CheckResultUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<CheckResultTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CheckResultTable>? orderBy,
    _i1.OrderByListBuilder<CheckResultTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<CheckResult>(
      columnValues: columnValues(CheckResult.t.updateTable),
      where: where(CheckResult.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CheckResult.t),
      orderByList: orderByList?.call(CheckResult.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [CheckResult]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<CheckResult>> delete(
    _i1.Session session,
    List<CheckResult> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<CheckResult>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [CheckResult].
  Future<CheckResult> deleteRow(
    _i1.Session session,
    CheckResult row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CheckResult>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<CheckResult>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<CheckResultTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<CheckResult>(
      where: where(CheckResult.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CheckResultTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<CheckResult>(
      where: where?.call(CheckResult.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class CheckResultAttachRowRepository {
  const CheckResultAttachRowRepository._();

  /// Creates a relation between the given [CheckResult] and [Mission]
  /// by setting the [CheckResult]'s foreign key `missionId` to refer to the [Mission].
  Future<void> mission(
    _i1.Session session,
    CheckResult checkResult,
    _i2.Mission mission, {
    _i1.Transaction? transaction,
  }) async {
    if (checkResult.id == null) {
      throw ArgumentError.notNull('checkResult.id');
    }
    if (mission.id == null) {
      throw ArgumentError.notNull('mission.id');
    }

    var $checkResult = checkResult.copyWith(missionId: mission.id);
    await session.db.updateRow<CheckResult>(
      $checkResult,
      columns: [CheckResult.t.missionId],
      transaction: transaction,
    );
  }
}
