//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `ACTIVE` - Active * `DISABLED` - Disabled * `EXPIRED` - Expired * `REVOKED` - Revoked
enum APIKeyStatusEnum {
  ACTIVE._(r'ACTIVE'),
  DISABLED._(r'DISABLED'),
  EXPIRED._(r'EXPIRED'),
  REVOKED._(r'REVOKED'),
  ;

  /// Instantiate a new enum with the provided value.
  const APIKeyStatusEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [APIKeyStatusEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static APIKeyStatusEnum? fromJson(dynamic value) => APIKeyStatusEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [APIKeyStatusEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<APIKeyStatusEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <APIKeyStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = APIKeyStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [APIKeyStatusEnum] to String,
/// and [decode] dynamic data back to [APIKeyStatusEnum].
class APIKeyStatusEnumTypeTransformer {
  factory APIKeyStatusEnumTypeTransformer() => _instance ??= const APIKeyStatusEnumTypeTransformer._();

  const APIKeyStatusEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(APIKeyStatusEnum data) => data._value;

  /// Returns the instance of [APIKeyStatusEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  APIKeyStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is APIKeyStatusEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'ACTIVE': return APIKeyStatusEnum.ACTIVE;
        case r'DISABLED': return APIKeyStatusEnum.DISABLED;
        case r'EXPIRED': return APIKeyStatusEnum.EXPIRED;
        case r'REVOKED': return APIKeyStatusEnum.REVOKED;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static APIKeyStatusEnumTypeTransformer? _instance;
}

