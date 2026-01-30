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
import 'condition_type.dart' as _i2;
import 'mission.dart' as _i3;
import 'package:scout_butler_client/src/protocol/protocol.dart' as _i4;

abstract class Condition implements _i1.SerializableModel {
  Condition._({
    this.id,
    required this.description,
    required this.type,
    required this.param,
    required this.missionId,
    this.mission,
  });

  factory Condition({
    int? id,
    required String description,
    required _i2.ConditionType type,
    required String param,
    required int missionId,
    _i3.Mission? mission,
  }) = _ConditionImpl;

  factory Condition.fromJson(Map<String, dynamic> jsonSerialization) {
    return Condition(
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
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String description;

  _i2.ConditionType type;

  String param;

  int missionId;

  _i3.Mission? mission;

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
    };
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
    return Condition(
      id: id is int? ? id : this.id,
      description: description ?? this.description,
      type: type ?? this.type,
      param: param ?? this.param,
      missionId: missionId ?? this.missionId,
      mission: mission is _i3.Mission? ? mission : this.mission?.copyWith(),
    );
  }
}
