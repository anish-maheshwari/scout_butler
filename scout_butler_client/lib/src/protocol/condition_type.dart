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

enum ConditionType implements _i1.SerializableModel {
  status200,
  textExists,
  selectorExists,
  textNotExists,
  priceLessThan,
  priceGreaterThan,
  sizeEquals;

  static ConditionType fromJson(String name) {
    switch (name) {
      case 'status200':
        return ConditionType.status200;
      case 'textExists':
        return ConditionType.textExists;
      case 'selectorExists':
        return ConditionType.selectorExists;
      case 'textNotExists':
        return ConditionType.textNotExists;
      case 'priceLessThan':
        return ConditionType.priceLessThan;
      case 'priceGreaterThan':
        return ConditionType.priceGreaterThan;
      case 'sizeEquals':
        return ConditionType.sizeEquals;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "ConditionType"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
