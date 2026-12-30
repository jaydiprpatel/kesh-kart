//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `NOT_CHECKED` - Not checked * `SAFE` - Safe * `UNSAFE` - Unsafe * `UNKNOWN` - Unknown
enum SafetyStatusEnum {
  NOT_CHECKED._(r'NOT_CHECKED'),
  SAFE._(r'SAFE'),
  UNSAFE._(r'UNSAFE'),
  UNKNOWN._(r'UNKNOWN'),
  ;

  /// Instantiate a new enum with the provided value.
  const SafetyStatusEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [SafetyStatusEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static SafetyStatusEnum? fromJson(dynamic value) => SafetyStatusEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [SafetyStatusEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<SafetyStatusEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SafetyStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SafetyStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SafetyStatusEnum] to String,
/// and [decode] dynamic data back to [SafetyStatusEnum].
class SafetyStatusEnumTypeTransformer {
  factory SafetyStatusEnumTypeTransformer() => _instance ??= const SafetyStatusEnumTypeTransformer._();

  const SafetyStatusEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(SafetyStatusEnum data) => data._value;

  /// Returns the instance of [SafetyStatusEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SafetyStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is SafetyStatusEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'NOT_CHECKED': return SafetyStatusEnum.NOT_CHECKED;
        case r'SAFE': return SafetyStatusEnum.SAFE;
        case r'UNSAFE': return SafetyStatusEnum.UNSAFE;
        case r'UNKNOWN': return SafetyStatusEnum.UNKNOWN;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static SafetyStatusEnumTypeTransformer? _instance;
}

