//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `SUCCESS` - Success * `FAILED` - Failed
enum DeliveryStatusEnum {
  SUCCESS._(r'SUCCESS'),
  FAILED._(r'FAILED'),
  ;

  /// Instantiate a new enum with the provided value.
  const DeliveryStatusEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [DeliveryStatusEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static DeliveryStatusEnum? fromJson(dynamic value) => DeliveryStatusEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [DeliveryStatusEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<DeliveryStatusEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <DeliveryStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DeliveryStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [DeliveryStatusEnum] to String,
/// and [decode] dynamic data back to [DeliveryStatusEnum].
class DeliveryStatusEnumTypeTransformer {
  factory DeliveryStatusEnumTypeTransformer() => _instance ??= const DeliveryStatusEnumTypeTransformer._();

  const DeliveryStatusEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(DeliveryStatusEnum data) => data._value;

  /// Returns the instance of [DeliveryStatusEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  DeliveryStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is DeliveryStatusEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'SUCCESS': return DeliveryStatusEnum.SUCCESS;
        case r'FAILED': return DeliveryStatusEnum.FAILED;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static DeliveryStatusEnumTypeTransformer? _instance;
}

