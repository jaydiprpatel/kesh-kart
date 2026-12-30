//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `TXT` - TXT * `CNAME` - CNAME
enum VerificationMethodEnum {
  TXT._(r'TXT'),
  CNAME._(r'CNAME'),
  ;

  /// Instantiate a new enum with the provided value.
  const VerificationMethodEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [VerificationMethodEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static VerificationMethodEnum? fromJson(dynamic value) => VerificationMethodEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [VerificationMethodEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<VerificationMethodEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <VerificationMethodEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = VerificationMethodEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [VerificationMethodEnum] to String,
/// and [decode] dynamic data back to [VerificationMethodEnum].
class VerificationMethodEnumTypeTransformer {
  factory VerificationMethodEnumTypeTransformer() => _instance ??= const VerificationMethodEnumTypeTransformer._();

  const VerificationMethodEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(VerificationMethodEnum data) => data._value;

  /// Returns the instance of [VerificationMethodEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  VerificationMethodEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is VerificationMethodEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'TXT': return VerificationMethodEnum.TXT;
        case r'CNAME': return VerificationMethodEnum.CNAME;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static VerificationMethodEnumTypeTransformer? _instance;
}

