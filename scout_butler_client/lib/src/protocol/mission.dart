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
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'condition.dart' as _i2;
import 'package:scout_butler_client/src/protocol/protocol.dart' as _i3;

abstract class Mission implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
