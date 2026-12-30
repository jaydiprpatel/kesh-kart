//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `PENDING` - Pending * `VERIFYING` - Verifying * `VERIFIED` - Verified * `SSL_PROVISIONING` - SSL Provisioning * `ACTIVE` - Active * `EXPIRED` - Expired * `FAILED` - Failed * `DISABLED` - Disabled
enum CustomDomainStatusEnum {
  PENDING._(r'PENDING'),
  VERIFYING._(r'VERIFYING'),
  VERIFIED._(r'VERIFIED'),
  SSL_PROVISIONING._(r'SSL_PROVISIONING'),
  ACTIVE._(r'ACTIVE'),
  EXPIRED._(r'EXPIRED'),
  FAILED._(r'FAILED'),
  DISABLED._(r'DISABLED'),
  ;

  /// Instantiate a new enum with the provided value.
  const CustomDomainStatusEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [CustomDomainStatusEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static CustomDomainStatusEnum? fromJson(dynamic value) => CustomDomainStatusEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [CustomDomainStatusEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<CustomDomainStatusEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CustomDomainStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CustomDomainStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [CustomDomainStatusEnum] to String,
/// and [decode] dynamic data back to [CustomDomainStatusEnum].
class CustomDomainStatusEnumTypeTransformer {
  factory CustomDomainStatusEnumTypeTransformer() => _instance ??= const CustomDomainStatusEnumTypeTransformer._();

  const CustomDomainStatusEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(CustomDomainStatusEnum data) => data._value;

  /// Returns the instance of [CustomDomainStatusEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  CustomDomainStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is CustomDomainStatusEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'PENDING': return CustomDomainStatusEnum.PENDING;
        case r'VERIFYING': return CustomDomainStatusEnum.VERIFYING;
        case r'VERIFIED': return CustomDomainStatusEnum.VERIFIED;
        case r'SSL_PROVISIONING': return CustomDomainStatusEnum.SSL_PROVISIONING;
        case r'ACTIVE': return CustomDomainStatusEnum.ACTIVE;
        case r'EXPIRED': return CustomDomainStatusEnum.EXPIRED;
        case r'FAILED': return CustomDomainStatusEnum.FAILED;
        case r'DISABLED': return CustomDomainStatusEnum.DISABLED;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static CustomDomainStatusEnumTypeTransformer? _instance;
}

