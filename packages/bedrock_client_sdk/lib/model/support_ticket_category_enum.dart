//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `BILLING` - Billing * `TECHNICAL` - Technical * `GENERAL` - General * `FEATURE_REQUEST` - Feature Request
enum SupportTicketCategoryEnum {
  BILLING._(r'BILLING'),
  TECHNICAL._(r'TECHNICAL'),
  GENERAL._(r'GENERAL'),
  FEATURE_REQUEST._(r'FEATURE_REQUEST'),
  ;

  /// Instantiate a new enum with the provided value.
  const SupportTicketCategoryEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [SupportTicketCategoryEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static SupportTicketCategoryEnum? fromJson(dynamic value) => SupportTicketCategoryEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [SupportTicketCategoryEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<SupportTicketCategoryEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SupportTicketCategoryEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SupportTicketCategoryEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SupportTicketCategoryEnum] to String,
/// and [decode] dynamic data back to [SupportTicketCategoryEnum].
class SupportTicketCategoryEnumTypeTransformer {
  factory SupportTicketCategoryEnumTypeTransformer() => _instance ??= const SupportTicketCategoryEnumTypeTransformer._();

  const SupportTicketCategoryEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(SupportTicketCategoryEnum data) => data._value;

  /// Returns the instance of [SupportTicketCategoryEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SupportTicketCategoryEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is SupportTicketCategoryEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'BILLING': return SupportTicketCategoryEnum.BILLING;
        case r'TECHNICAL': return SupportTicketCategoryEnum.TECHNICAL;
        case r'GENERAL': return SupportTicketCategoryEnum.GENERAL;
        case r'FEATURE_REQUEST': return SupportTicketCategoryEnum.FEATURE_REQUEST;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static SupportTicketCategoryEnumTypeTransformer? _instance;
}

