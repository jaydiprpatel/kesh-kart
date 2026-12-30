//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `L` - Low * `M` - Medium * `Q` - Quartile * `H` - High
enum ErrorCorrectionEnum {
  L._(r'L'),
  M._(r'M'),
  Q._(r'Q'),
  H._(r'H'),
  ;

  /// Instantiate a new enum with the provided value.
  const ErrorCorrectionEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [ErrorCorrectionEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static ErrorCorrectionEnum? fromJson(dynamic value) => ErrorCorrectionEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [ErrorCorrectionEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<ErrorCorrectionEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ErrorCorrectionEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ErrorCorrectionEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ErrorCorrectionEnum] to String,
/// and [decode] dynamic data back to [ErrorCorrectionEnum].
class ErrorCorrectionEnumTypeTransformer {
  factory ErrorCorrectionEnumTypeTransformer() => _instance ??= const ErrorCorrectionEnumTypeTransformer._();

  const ErrorCorrectionEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(ErrorCorrectionEnum data) => data._value;

  /// Returns the instance of [ErrorCorrectionEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ErrorCorrectionEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is ErrorCorrectionEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'L': return ErrorCorrectionEnum.L;
        case r'M': return ErrorCorrectionEnum.M;
        case r'Q': return ErrorCorrectionEnum.Q;
        case r'H': return ErrorCorrectionEnum.H;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static ErrorCorrectionEnumTypeTransformer? _instance;
}

