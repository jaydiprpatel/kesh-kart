//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `LOW` - Low * `MEDIUM` - Medium * `HIGH` - High * `URGENT` - Urgent
enum PriorityEnum {
  LOW._(r'LOW'),
  MEDIUM._(r'MEDIUM'),
  HIGH._(r'HIGH'),
  URGENT._(r'URGENT'),
  ;

  /// Instantiate a new enum with the provided value.
  const PriorityEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [PriorityEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static PriorityEnum? fromJson(dynamic value) => PriorityEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [PriorityEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<PriorityEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PriorityEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PriorityEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [PriorityEnum] to String,
/// and [decode] dynamic data back to [PriorityEnum].
class PriorityEnumTypeTransformer {
  factory PriorityEnumTypeTransformer() => _instance ??= const PriorityEnumTypeTransformer._();

  const PriorityEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(PriorityEnum data) => data._value;

  /// Returns the instance of [PriorityEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  PriorityEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is PriorityEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'LOW': return PriorityEnum.LOW;
        case r'MEDIUM': return PriorityEnum.MEDIUM;
        case r'HIGH': return PriorityEnum.HIGH;
        case r'URGENT': return PriorityEnum.URGENT;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static PriorityEnumTypeTransformer? _instance;
}

