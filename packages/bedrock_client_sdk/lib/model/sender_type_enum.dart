//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `CUSTOMER` - Customer * `AGENT` - Agent * `SYSTEM` - System
enum SenderTypeEnum {
  CUSTOMER._(r'CUSTOMER'),
  AGENT._(r'AGENT'),
  SYSTEM._(r'SYSTEM'),
  ;

  /// Instantiate a new enum with the provided value.
  const SenderTypeEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [SenderTypeEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static SenderTypeEnum? fromJson(dynamic value) => SenderTypeEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [SenderTypeEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<SenderTypeEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SenderTypeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SenderTypeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SenderTypeEnum] to String,
/// and [decode] dynamic data back to [SenderTypeEnum].
class SenderTypeEnumTypeTransformer {
  factory SenderTypeEnumTypeTransformer() => _instance ??= const SenderTypeEnumTypeTransformer._();

  const SenderTypeEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(SenderTypeEnum data) => data._value;

  /// Returns the instance of [SenderTypeEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SenderTypeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is SenderTypeEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'CUSTOMER': return SenderTypeEnum.CUSTOMER;
        case r'AGENT': return SenderTypeEnum.AGENT;
        case r'SYSTEM': return SenderTypeEnum.SYSTEM;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static SenderTypeEnumTypeTransformer? _instance;
}

