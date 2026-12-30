//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `ACTIVE` - Active * `DISABLED` - Disabled * `FAILED` - Failed
enum WebhookEndpointStatusEnum {
  ACTIVE._(r'ACTIVE'),
  DISABLED._(r'DISABLED'),
  FAILED._(r'FAILED'),
  ;

  /// Instantiate a new enum with the provided value.
  const WebhookEndpointStatusEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [WebhookEndpointStatusEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static WebhookEndpointStatusEnum? fromJson(dynamic value) => WebhookEndpointStatusEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [WebhookEndpointStatusEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<WebhookEndpointStatusEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WebhookEndpointStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhookEndpointStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [WebhookEndpointStatusEnum] to String,
/// and [decode] dynamic data back to [WebhookEndpointStatusEnum].
class WebhookEndpointStatusEnumTypeTransformer {
  factory WebhookEndpointStatusEnumTypeTransformer() => _instance ??= const WebhookEndpointStatusEnumTypeTransformer._();

  const WebhookEndpointStatusEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(WebhookEndpointStatusEnum data) => data._value;

  /// Returns the instance of [WebhookEndpointStatusEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  WebhookEndpointStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is WebhookEndpointStatusEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'ACTIVE': return WebhookEndpointStatusEnum.ACTIVE;
        case r'DISABLED': return WebhookEndpointStatusEnum.DISABLED;
        case r'FAILED': return WebhookEndpointStatusEnum.FAILED;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static WebhookEndpointStatusEnumTypeTransformer? _instance;
}

