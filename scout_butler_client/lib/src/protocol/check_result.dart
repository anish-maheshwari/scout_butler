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
import 'mission.dart' as _i2;
import 'package:scout_butler_client/src/protocol/protocol.dart' as _i3;

abstract class CheckResult implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int missionId;

  _i2.Mission? mission;

  DateTime timestamp;

  bool success;

  String message;

  String? data;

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
