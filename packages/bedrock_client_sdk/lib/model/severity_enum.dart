//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `MINOR` - Minor Outage * `MAJOR` - Major Outage * `CRITICAL` - Critical System Outage
enum SeverityEnum {
  MINOR._(r'MINOR'),
  MAJOR._(r'MAJOR'),
  CRITICAL._(r'CRITICAL'),
  ;

  /// Instantiate a new enum with the provided value.
  const SeverityEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [SeverityEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static SeverityEnum? fromJson(dynamic value) => SeverityEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [SeverityEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<SeverityEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SeverityEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SeverityEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SeverityEnum] to String,
/// and [decode] dynamic data back to [SeverityEnum].
class SeverityEnumTypeTransformer {
  factory SeverityEnumTypeTransformer() => _instance ??= const SeverityEnumTypeTransformer._();

  const SeverityEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(SeverityEnum data) => data._value;

  /// Returns the instance of [SeverityEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SeverityEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is SeverityEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'MINOR': return SeverityEnum.MINOR;
        case r'MAJOR': return SeverityEnum.MAJOR;
        case r'CRITICAL': return SeverityEnum.CRITICAL;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static SeverityEnumTypeTransformer? _instance;
}

