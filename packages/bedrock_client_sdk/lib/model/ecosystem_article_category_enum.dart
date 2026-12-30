//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `GUIDES` - Guides * `FAQ` - FAQ * `CLI` - CLI Guide * `SDK` - SDK Guide * `API` - API Reference
enum EcosystemArticleCategoryEnum {
  GUIDES._(r'GUIDES'),
  FAQ._(r'FAQ'),
  CLI._(r'CLI'),
  SDK._(r'SDK'),
  API._(r'API'),
  ;

  /// Instantiate a new enum with the provided value.
  const EcosystemArticleCategoryEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [EcosystemArticleCategoryEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static EcosystemArticleCategoryEnum? fromJson(dynamic value) => EcosystemArticleCategoryEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [EcosystemArticleCategoryEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<EcosystemArticleCategoryEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EcosystemArticleCategoryEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EcosystemArticleCategoryEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [EcosystemArticleCategoryEnum] to String,
/// and [decode] dynamic data back to [EcosystemArticleCategoryEnum].
class EcosystemArticleCategoryEnumTypeTransformer {
  factory EcosystemArticleCategoryEnumTypeTransformer() => _instance ??= const EcosystemArticleCategoryEnumTypeTransformer._();

  const EcosystemArticleCategoryEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(EcosystemArticleCategoryEnum data) => data._value;

  /// Returns the instance of [EcosystemArticleCategoryEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  EcosystemArticleCategoryEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is EcosystemArticleCategoryEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'GUIDES': return EcosystemArticleCategoryEnum.GUIDES;
        case r'FAQ': return EcosystemArticleCategoryEnum.FAQ;
        case r'CLI': return EcosystemArticleCategoryEnum.CLI;
        case r'SDK': return EcosystemArticleCategoryEnum.SDK;
        case r'API': return EcosystemArticleCategoryEnum.API;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static EcosystemArticleCategoryEnumTypeTransformer? _instance;
}

