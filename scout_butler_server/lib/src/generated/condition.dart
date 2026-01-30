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
import 'condition_type.dart' as _i2;
import 'mission.dart' as _i3;
import 'package:scout_butler_server/src/generated/protocol.dart' as _i4;

abstract class Condition
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Condition._({
    this.id,
    required this.description,
    required this.type,
    required this.param,
    required this.missionId,
    this.mission,
  }) : _missionConditionsMissionId = null;

  factory Condition({
    int? id,
    required String description,
    required _i2.ConditionType type,
    required String param,
    required int missionId,
    _i3.Mission? mission,
  }) = _ConditionImpl;

  factory Condition.fromJson(Map<String, dynamic> jsonSerialization) {
    return ConditionImplicit._(
      id: jsonSerialization['id'] as int?,
      description: jsonSerialization['description'] as String,
      type: _i2.ConditionType.fromJson((jsonSerialization['type'] as String)),
      param: jsonSerialization['param'] as String,
      missionId: jsonSerialization['missionId'] as int,
      mission: jsonSerialization['mission'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.Mission>(
              jsonSerialization['mission'],
            ),
      $_missionConditionsMissionId:
          jsonSerialization['_missionConditionsMissionId'] as int?,
    );
  }

  static final t = ConditionTable();

  static const db = ConditionRepository._();

  @override
  int? id;

  String description;

  _i2.ConditionType type;

  String param;

  int missionId;

  _i3.Mission? mission;

  final int? _missionConditionsMissionId;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Condition]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Condition copyWith({
    int? id,
    String? description,
    _i2.ConditionType? type,
    String? param,
    int? missionId,
    _i3.Mission? mission,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Condition',
      if (id != null) 'id': id,
      'description': description,
      'type': type.toJson(),
      'param': param,
      'missionId': missionId,
      if (mission != null) 'mission': mission?.toJson(),
      if (_missionConditionsMissionId != null)
        '_missionConditionsMissionId': _missionConditionsMissionId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Condition',
      if (id != null) 'id': id,
      'description': description,
      'type': type.toJson(),
      'param': param,
      'missionId': missionId,
      if (mission != null) 'mission': mission?.toJsonForProtocol(),
    };
  }

  static ConditionInclude include({_i3.MissionInclude? mission}) {
    return ConditionInclude._(mission: mission);
  }

  static ConditionIncludeList includeList({
    _i1.WhereExpressionBuilder<ConditionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ConditionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ConditionTable>? orderByList,
    ConditionInclude? include,
  }) {
    return ConditionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Condition.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Condition.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ConditionImpl extends Condition {
  _ConditionImpl({
    int? id,
    required String description,
    required _i2.ConditionType type,
    required String param,
    required int missionId,
    _i3.Mission? mission,
  }) : super._(
         id: id,
         description: description,
         type: type,
         param: param,
         missionId: missionId,
         mission: mission,
       );

  /// Returns a shallow copy of this [Condition]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Condition copyWith({
    Object? id = _Undefined,
    String? description,
    _i2.ConditionType? type,
    String? param,
    int? missionId,
    Object? mission = _Undefined,
  }) {
    return ConditionImplicit._(
      id: id is int? ? id : this.id,
      description: description ?? this.description,
      type: type ?? this.type,
      param: param ?? this.param,
      missionId: missionId ?? this.missionId,
      mission: mission is _i3.Mission? ? mission : this.mission?.copyWith(),
      $_missionConditionsMissionId: this._missionConditionsMissionId,
    );
  }
}

class ConditionImplicit extends _ConditionImpl {
  ConditionImplicit._({
    int? id,
    required String description,
    required _i2.ConditionType type,
    required String param,
    required int missionId,
    _i3.Mission? mission,
    int? $_missionConditionsMissionId,
  }) : _missionConditionsMissionId = $_missionConditionsMissionId,
       super(
         id: id,
         description: description,
         type: type,
         param: param,
         missionId: missionId,
         mission: mission,
       );

  factory ConditionImplicit(
    Condition condition, {
    int? $_missionConditionsMissionId,
  }) {
    return ConditionImplicit._(
      id: condition.id,
      description: condition.description,
      type: condition.type,
      param: condition.param,
      missionId: condition.missionId,
      mission: condition.mission,
      $_missionConditionsMissionId: $_missionConditionsMissionId,
    );
  }

  @override
  final int? _missionConditionsMissionId;
}

class ConditionUpdateTable extends _i1.UpdateTable<ConditionTable> {
  ConditionUpdateTable(super.table);

  _i1.ColumnValue<String, String> description(String value) => _i1.ColumnValue(
    table.description,
    value,
  );

  _i1.ColumnValue<_i2.ConditionType, _i2.ConditionType> type(
    _i2.ConditionType value,
  ) => _i1.ColumnValue(
    table.type,
    value,
  );

  _i1.ColumnValue<String, String> param(String value) => _i1.ColumnValue(
    table.param,
    value,
  );

  _i1.ColumnValue<int, int> missionId(int value) => _i1.ColumnValue(
    table.missionId,
    value,
  );

  _i1.ColumnValue<int, int> $_missionConditionsMissionId(int? value) =>
      _i1.ColumnValue(
        table.$_missionConditionsMissionId,
        value,
      );
}

class ConditionTable extends _i1.Table<int?> {
  ConditionTable({super.tableRelation}) : super(tableName: 'condition') {
    updateTable = ConditionUpdateTable(this);
    description = _i1.ColumnString(
      'description',
      this,
    );
    type = _i1.ColumnEnum(
      'type',
      this,
      _i1.EnumSerialization.byName,
    );
    param = _i1.ColumnString(
      'param',
      this,
    );
    missionId = _i1.ColumnInt(
      'missionId',
      this,
    );
    $_missionConditionsMissionId = _i1.ColumnInt(
      '_missionConditionsMissionId',
      this,
    );
  }

  late final ConditionUpdateTable updateTable;

  late final _i1.ColumnString description;

  late final _i1.ColumnEnum<_i2.ConditionType> type;

  late final _i1.ColumnString param;

  late final _i1.ColumnInt missionId;

  _i3.MissionTable? _mission;

  late final _i1.ColumnInt $_missionConditionsMissionId;

  _i3.MissionTable get mission {
    if (_mission != null) return _mission!;
    _mission = _i1.createRelationTable(
      relationFieldName: 'mission',
      field: Condition.t.missionId,
      foreignField: _i3.Mission.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.MissionTable(tableRelation: foreignTableRelation),
    );
    return _mission!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    description,
    type,
    param,
    missionId,
    $_missionConditionsMissionId,
  ];

  @override
  List<_i1.Column> get managedColumns => [
    id,
    description,
    type,
    param,
    missionId,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'mission') {
      return mission;
    }
    return null;
  }
}

class ConditionInclude extends _i1.IncludeObject {
  ConditionInclude._({_i3.MissionInclude? mission}) {
    _mission = mission;
  }

  _i3.MissionInclude? _mission;

  @override
  Map<String, _i1.Include?> get includes => {'mission': _mission};

  @override
  _i1.Table<int?> get table => Condition.t;
}

class ConditionIncludeList extends _i1.IncludeList {
  ConditionIncludeList._({
    _i1.WhereExpressionBuilder<ConditionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Condition.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Condition.t;
}

class ConditionRepository {
  const ConditionRepository._();

  final attachRow = const ConditionAttachRowRepository._();

  /// Returns a list of [Condition]s matching the given query parameters.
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
  Future<List<Condition>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ConditionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ConditionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ConditionTable>? orderByList,
    _i1.Transaction? transaction,
    ConditionInclude? include,
  }) async {
    return session.db.find<Condition>(
      where: where?.call(Condition.t),
      orderBy: orderBy?.call(Condition.t),
      orderByList: orderByList?.call(Condition.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [Condition] matching the given query parameters.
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
  Future<Condition?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ConditionTable>? where,
    int? offset,
    _i1.OrderByBuilder<ConditionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ConditionTable>? orderByList,
    _i1.Transaction? transaction,
    ConditionInclude? include,
  }) async {
    return session.db.findFirstRow<Condition>(
      where: where?.call(Condition.t),
      orderBy: orderBy?.call(Condition.t),
      orderByList: orderByList?.call(Condition.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [Condition] by its [id] or null if no such row exists.
  Future<Condition?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    ConditionInclude? include,
  }) async {
    return session.db.findById<Condition>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [Condition]s in the list and returns the inserted rows.
  ///
  /// The returned [Condition]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Condition>> insert(
    _i1.Session session,
    List<Condition> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Condition>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Condition] and returns the inserted row.
  ///
  /// The returned [Condition] will have its `id` field set.
  Future<Condition> insertRow(
    _i1.Session session,
    Condition row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Condition>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Condition]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Condition>> update(
    _i1.Session session,
    List<Condition> rows, {
    _i1.ColumnSelections<ConditionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Condition>(
      rows,
      columns: columns?.call(Condition.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Condition]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Condition> updateRow(
    _i1.Session session,
    Condition row, {
    _i1.ColumnSelections<ConditionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Condition>(
      row,
      columns: columns?.call(Condition.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Condition] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Condition?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<ConditionUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Condition>(
      id,
      columnValues: columnValues(Condition.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Condition]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Condition>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<ConditionUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ConditionTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ConditionTable>? orderBy,
    _i1.OrderByListBuilder<ConditionTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Condition>(
      columnValues: columnValues(Condition.t.updateTable),
      where: where(Condition.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Condition.t),
      orderByList: orderByList?.call(Condition.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Condition]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Condition>> delete(
    _i1.Session session,
    List<Condition> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Condition>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Condition].
  Future<Condition> deleteRow(
    _i1.Session session,
    Condition row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Condition>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Condition>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ConditionTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Condition>(
      where: where(Condition.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ConditionTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Condition>(
      where: where?.call(Condition.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class ConditionAttachRowRepository {
  const ConditionAttachRowRepository._();

  /// Creates a relation between the given [Condition] and [Mission]
  /// by setting the [Condition]'s foreign key `missionId` to refer to the [Mission].
  Future<void> mission(
    _i1.Session session,
    Condition condition,
    _i3.Mission mission, {
    _i1.Transaction? transaction,
  }) async {
    if (condition.id == null) {
      throw ArgumentError.notNull('condition.id');
    }
    if (mission.id == null) {
      throw ArgumentError.notNull('mission.id');
    }

    var $condition = condition.copyWith(missionId: mission.id);
    await session.db.updateRow<Condition>(
      $condition,
      columns: [Condition.t.missionId],
      transaction: transaction,
    );
  }
}
