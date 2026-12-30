//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `PENDING` - Pending * `ACCEPTED` - Accepted * `REJECTED` - Rejected * `CANCELLED` - Cancelled
enum Status3aeEnum {
  PENDING._(r'PENDING'),
  ACCEPTED._(r'ACCEPTED'),
  REJECTED._(r'REJECTED'),
  CANCELLED._(r'CANCELLED'),
  ;

  /// Instantiate a new enum with the provided value.
  const Status3aeEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [Status3aeEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static Status3aeEnum? fromJson(dynamic value) => Status3aeEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [Status3aeEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<Status3aeEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Status3aeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Status3aeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [Status3aeEnum] to String,
/// and [decode] dynamic data back to [Status3aeEnum].
class Status3aeEnumTypeTransformer {
  factory Status3aeEnumTypeTransformer() => _instance ??= const Status3aeEnumTypeTransformer._();

  const Status3aeEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(Status3aeEnum data) => data._value;

  /// Returns the instance of [Status3aeEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  Status3aeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is Status3aeEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'PENDING': return Status3aeEnum.PENDING;
        case r'ACCEPTED': return Status3aeEnum.ACCEPTED;
        case r'REJECTED': return Status3aeEnum.REJECTED;
        case r'CANCELLED': return Status3aeEnum.CANCELLED;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static Status3aeEnumTypeTransformer? _instance;
}

