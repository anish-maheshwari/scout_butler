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
import 'condition.dart' as _i2;
import 'package:scout_butler_server/src/generated/protocol.dart' as _i3;

abstract class Mission
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Mission._({
    this.id,
    required this.name,
    this.description,
    required this.url,
    this.imageUri,
    this.lastPrice,
    this.lastSize,
    required this.frequency,
    required this.isActive,
    required this.userInfoId,
    this.conditions,
  });

  factory Mission({
    int? id,
    required String name,
    String? description,
    required String url,
    String? imageUri,
    double? lastPrice,
    String? lastSize,
    required int frequency,
    required bool isActive,
    required int userInfoId,
    List<_i2.Condition>? conditions,
  }) = _MissionImpl;

  factory Mission.fromJson(Map<String, dynamic> jsonSerialization) {
    return Mission(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      url: jsonSerialization['url'] as String,
      imageUri: jsonSerialization['imageUri'] as String?,
      lastPrice: (jsonSerialization['lastPrice'] as num?)?.toDouble(),
      lastSize: jsonSerialization['lastSize'] as String?,
      frequency: jsonSerialization['frequency'] as int,
      isActive: jsonSerialization['isActive'] as bool,
      userInfoId: jsonSerialization['userInfoId'] as int,
      conditions: jsonSerialization['conditions'] == null
          ? null
          : _i3.Protocol().deserialize<List<_i2.Condition>>(
              jsonSerialization['conditions'],
            ),
    );
  }

  static final t = MissionTable();

  static const db = MissionRepository._();

  @override
  int? id;

  String name;

  String? description;

  String url;

  String? imageUri;

  double? lastPrice;

  String? lastSize;

  int frequency;

  bool isActive;

  int userInfoId;

  List<_i2.Condition>? conditions;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Mission]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Mission copyWith({
    int? id,
    String? name,
    String? description,
    String? url,
    String? imageUri,
    double? lastPrice,
    String? lastSize,
    int? frequency,
    bool? isActive,
    int? userInfoId,
    List<_i2.Condition>? conditions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Mission',
      if (id != null) 'id': id,
      'name': name,
      if (description != null) 'description': description,
      'url': url,
      if (imageUri != null) 'imageUri': imageUri,
      if (lastPrice != null) 'lastPrice': lastPrice,
      if (lastSize != null) 'lastSize': lastSize,
      'frequency': frequency,
      'isActive': isActive,
      'userInfoId': userInfoId,
      if (conditions != null)
        'conditions': conditions?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Mission',
      if (id != null) 'id': id,
      'name': name,
      if (description != null) 'description': description,
      'url': url,
      if (imageUri != null) 'imageUri': imageUri,
      if (lastPrice != null) 'lastPrice': lastPrice,
      if (lastSize != null) 'lastSize': lastSize,
      'frequency': frequency,
      'isActive': isActive,
      'userInfoId': userInfoId,
      if (conditions != null)
        'conditions': conditions?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
    };
  }

  static MissionInclude include({_i2.ConditionIncludeList? conditions}) {
    return MissionInclude._(conditions: conditions);
  }

  static MissionIncludeList includeList({
    _i1.WhereExpressionBuilder<MissionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MissionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MissionTable>? orderByList,
    MissionInclude? include,
  }) {
    return MissionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Mission.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Mission.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MissionImpl extends Mission {
  _MissionImpl({
    int? id,
    required String name,
    String? description,
    required String url,
    String? imageUri,
    double? lastPrice,
    String? lastSize,
    required int frequency,
    required bool isActive,
    required int userInfoId,
    List<_i2.Condition>? conditions,
  }) : super._(
         id: id,
         name: name,
         description: description,
         url: url,
         imageUri: imageUri,
         lastPrice: lastPrice,
         lastSize: lastSize,
         frequency: frequency,
         isActive: isActive,
         userInfoId: userInfoId,
         conditions: conditions,
       );

  /// Returns a shallow copy of this [Mission]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Mission copyWith({
    Object? id = _Undefined,
    String? name,
    Object? description = _Undefined,
    String? url,
    Object? imageUri = _Undefined,
    Object? lastPrice = _Undefined,
    Object? lastSize = _Undefined,
    int? frequency,
    bool? isActive,
    int? userInfoId,
    Object? conditions = _Undefined,
  }) {
    return Mission(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      url: url ?? this.url,
      imageUri: imageUri is String? ? imageUri : this.imageUri,
      lastPrice: lastPrice is double? ? lastPrice : this.lastPrice,
      lastSize: lastSize is String? ? lastSize : this.lastSize,
      frequency: frequency ?? this.frequency,
      isActive: isActive ?? this.isActive,
      userInfoId: userInfoId ?? this.userInfoId,
      conditions: conditions is List<_i2.Condition>?
          ? conditions
          : this.conditions?.map((e0) => e0.copyWith()).toList(),
    );
  }
}

class MissionUpdateTable extends _i1.UpdateTable<MissionTable> {
  MissionUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<String, String> description(String? value) => _i1.ColumnValue(
    table.description,
    value,
  );

  _i1.ColumnValue<String, String> url(String value) => _i1.ColumnValue(
    table.url,
    value,
  );

  _i1.ColumnValue<String, String> imageUri(String? value) => _i1.ColumnValue(
    table.imageUri,
    value,
  );

  _i1.ColumnValue<double, double> lastPrice(double? value) => _i1.ColumnValue(
    table.lastPrice,
    value,
  );

  _i1.ColumnValue<String, String> lastSize(String? value) => _i1.ColumnValue(
    table.lastSize,
    value,
  );

  _i1.ColumnValue<int, int> frequency(int value) => _i1.ColumnValue(
    table.frequency,
    value,
  );

  _i1.ColumnValue<bool, bool> isActive(bool value) => _i1.ColumnValue(
    table.isActive,
    value,
  );

  _i1.ColumnValue<int, int> userInfoId(int value) => _i1.ColumnValue(
    table.userInfoId,
    value,
  );
}

class MissionTable extends _i1.Table<int?> {
  MissionTable({super.tableRelation}) : super(tableName: 'mission') {
    updateTable = MissionUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    url = _i1.ColumnString(
      'url',
      this,
    );
    imageUri = _i1.ColumnString(
      'imageUri',
      this,
    );
    lastPrice = _i1.ColumnDouble(
      'lastPrice',
      this,
    );
    lastSize = _i1.ColumnString(
      'lastSize',
      this,
    );
    frequency = _i1.ColumnInt(
      'frequency',
      this,
    );
    isActive = _i1.ColumnBool(
      'isActive',
      this,
    );
    userInfoId = _i1.ColumnInt(
      'userInfoId',
      this,
    );
  }

  late final MissionUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnString description;

  late final _i1.ColumnString url;

  late final _i1.ColumnString imageUri;

  late final _i1.ColumnDouble lastPrice;

  late final _i1.ColumnString lastSize;

  late final _i1.ColumnInt frequency;

  late final _i1.ColumnBool isActive;

  late final _i1.ColumnInt userInfoId;

  _i2.ConditionTable? ___conditions;

  _i1.ManyRelation<_i2.ConditionTable>? _conditions;

  _i2.ConditionTable get __conditions {
    if (___conditions != null) return ___conditions!;
    ___conditions = _i1.createRelationTable(
      relationFieldName: '__conditions',
      field: Mission.t.id,
      foreignField: _i2.Condition.t.$_missionConditionsMissionId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.ConditionTable(tableRelation: foreignTableRelation),
    );
    return ___conditions!;
  }

  _i1.ManyRelation<_i2.ConditionTable> get conditions {
    if (_conditions != null) return _conditions!;
    var relationTable = _i1.createRelationTable(
      relationFieldName: 'conditions',
      field: Mission.t.id,
      foreignField: _i2.Condition.t.$_missionConditionsMissionId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.ConditionTable(tableRelation: foreignTableRelation),
    );
    _conditions = _i1.ManyRelation<_i2.ConditionTable>(
      tableWithRelations: relationTable,
      table: _i2.ConditionTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _conditions!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    description,
    url,
    imageUri,
    lastPrice,
    lastSize,
    frequency,
    isActive,
    userInfoId,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'conditions') {
      return __conditions;
    }
    return null;
  }
}

class MissionInclude extends _i1.IncludeObject {
  MissionInclude._({_i2.ConditionIncludeList? conditions}) {
    _conditions = conditions;
  }

  _i2.ConditionIncludeList? _conditions;

  @override
  Map<String, _i1.Include?> get includes => {'conditions': _conditions};

  @override
  _i1.Table<int?> get table => Mission.t;
}

class MissionIncludeList extends _i1.IncludeList {
  MissionIncludeList._({
    _i1.WhereExpressionBuilder<MissionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Mission.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Mission.t;
}

class MissionRepository {
  const MissionRepository._();

  final attach = const MissionAttachRepository._();

  final attachRow = const MissionAttachRowRepository._();

  final detach = const MissionDetachRepository._();

  final detachRow = const MissionDetachRowRepository._();

  /// Returns a list of [Mission]s matching the given query parameters.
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
  Future<List<Mission>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MissionTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MissionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MissionTable>? orderByList,
    _i1.Transaction? transaction,
    MissionInclude? include,
  }) async {
    return session.db.find<Mission>(
      where: where?.call(Mission.t),
      orderBy: orderBy?.call(Mission.t),
      orderByList: orderByList?.call(Mission.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Returns the first matching [Mission] matching the given query parameters.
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
  Future<Mission?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MissionTable>? where,
    int? offset,
    _i1.OrderByBuilder<MissionTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<MissionTable>? orderByList,
    _i1.Transaction? transaction,
    MissionInclude? include,
  }) async {
    return session.db.findFirstRow<Mission>(
      where: where?.call(Mission.t),
      orderBy: orderBy?.call(Mission.t),
      orderByList: orderByList?.call(Mission.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
    );
  }

  /// Finds a single [Mission] by its [id] or null if no such row exists.
  Future<Mission?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
    MissionInclude? include,
  }) async {
    return session.db.findById<Mission>(
      id,
      transaction: transaction,
      include: include,
    );
  }

  /// Inserts all [Mission]s in the list and returns the inserted rows.
  ///
  /// The returned [Mission]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Mission>> insert(
    _i1.Session session,
    List<Mission> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Mission>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Mission] and returns the inserted row.
  ///
  /// The returned [Mission] will have its `id` field set.
  Future<Mission> insertRow(
    _i1.Session session,
    Mission row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Mission>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Mission]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Mission>> update(
    _i1.Session session,
    List<Mission> rows, {
    _i1.ColumnSelections<MissionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Mission>(
      rows,
      columns: columns?.call(Mission.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Mission]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Mission> updateRow(
    _i1.Session session,
    Mission row, {
    _i1.ColumnSelections<MissionTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Mission>(
      row,
      columns: columns?.call(Mission.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Mission] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Mission?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<MissionUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Mission>(
      id,
      columnValues: columnValues(Mission.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Mission]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Mission>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<MissionUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<MissionTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<MissionTable>? orderBy,
    _i1.OrderByListBuilder<MissionTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Mission>(
      columnValues: columnValues(Mission.t.updateTable),
      where: where(Mission.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Mission.t),
      orderByList: orderByList?.call(Mission.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Mission]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Mission>> delete(
    _i1.Session session,
    List<Mission> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Mission>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Mission].
  Future<Mission> deleteRow(
    _i1.Session session,
    Mission row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Mission>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Mission>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<MissionTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Mission>(
      where: where(Mission.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<MissionTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Mission>(
      where: where?.call(Mission.t),
      limit: limit,
      transaction: transaction,
    );
  }
}

class MissionAttachRepository {
  const MissionAttachRepository._();

  /// Creates a relation between this [Mission] and the given [Condition]s
  /// by setting each [Condition]'s foreign key `_missionConditionsMissionId` to refer to this [Mission].
  Future<void> conditions(
    _i1.Session session,
    Mission mission,
    List<_i2.Condition> condition, {
    _i1.Transaction? transaction,
  }) async {
    if (condition.any((e) => e.id == null)) {
      throw ArgumentError.notNull('condition.id');
    }
    if (mission.id == null) {
      throw ArgumentError.notNull('mission.id');
    }

    var $condition = condition
        .map(
          (e) => _i2.ConditionImplicit(
            e,
            $_missionConditionsMissionId: mission.id,
          ),
        )
        .toList();
    await session.db.update<_i2.Condition>(
      $condition,
      columns: [_i2.Condition.t.$_missionConditionsMissionId],
      transaction: transaction,
    );
  }
}

class MissionAttachRowRepository {
  const MissionAttachRowRepository._();

  /// Creates a relation between this [Mission] and the given [Condition]
  /// by setting the [Condition]'s foreign key `_missionConditionsMissionId` to refer to this [Mission].
  Future<void> conditions(
    _i1.Session session,
    Mission mission,
    _i2.Condition condition, {
    _i1.Transaction? transaction,
  }) async {
    if (condition.id == null) {
      throw ArgumentError.notNull('condition.id');
    }
    if (mission.id == null) {
      throw ArgumentError.notNull('mission.id');
    }

    var $condition = _i2.ConditionImplicit(
      condition,
      $_missionConditionsMissionId: mission.id,
    );
    await session.db.updateRow<_i2.Condition>(
      $condition,
      columns: [_i2.Condition.t.$_missionConditionsMissionId],
      transaction: transaction,
    );
  }
}

class MissionDetachRepository {
  const MissionDetachRepository._();

  /// Detaches the relation between this [Mission] and the given [Condition]
  /// by setting the [Condition]'s foreign key `_missionConditionsMissionId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> conditions(
    _i1.Session session,
    List<_i2.Condition> condition, {
    _i1.Transaction? transaction,
  }) async {
    if (condition.any((e) => e.id == null)) {
      throw ArgumentError.notNull('condition.id');
    }

    var $condition = condition
        .map(
          (e) => _i2.ConditionImplicit(
            e,
            $_missionConditionsMissionId: null,
          ),
        )
        .toList();
    await session.db.update<_i2.Condition>(
      $condition,
      columns: [_i2.Condition.t.$_missionConditionsMissionId],
      transaction: transaction,
    );
  }
}

class MissionDetachRowRepository {
  const MissionDetachRowRepository._();

  /// Detaches the relation between this [Mission] and the given [Condition]
  /// by setting the [Condition]'s foreign key `_missionConditionsMissionId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> conditions(
    _i1.Session session,
    _i2.Condition condition, {
    _i1.Transaction? transaction,
  }) async {
    if (condition.id == null) {
      throw ArgumentError.notNull('condition.id');
    }

    var $condition = _i2.ConditionImplicit(
      condition,
      $_missionConditionsMissionId: null,
    );
    await session.db.updateRow<_i2.Condition>(
      $condition,
      columns: [_i2.Condition.t.$_missionConditionsMissionId],
      transaction: transaction,
    );
  }
}
