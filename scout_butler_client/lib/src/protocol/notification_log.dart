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
import 'check_result.dart' as _i2;
import 'package:scout_butler_client/src/protocol/protocol.dart' as _i3;

abstract class NotificationLog implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int checkResultId;

  _i2.CheckResult? checkResult;

  String sentTo;

  DateTime timestamp;

  String channel;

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
