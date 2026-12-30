//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `OWNER` - Owner * `ADMIN` - Admin * `EDITOR` - Editor * `DEVELOPER` - Developer * `ANALYST` - Analyst * `BILLING_MANAGER` - Billing Manager * `VIEWER` - Viewer
enum RoleEnum {
  OWNER._(r'OWNER'),
  ADMIN._(r'ADMIN'),
  EDITOR._(r'EDITOR'),
  DEVELOPER._(r'DEVELOPER'),
  ANALYST._(r'ANALYST'),
  BILLING_MANAGER._(r'BILLING_MANAGER'),
  VIEWER._(r'VIEWER'),
  ;

  /// Instantiate a new enum with the provided value.
  const RoleEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [RoleEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static RoleEnum? fromJson(dynamic value) => RoleEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [RoleEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<RoleEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RoleEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RoleEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [RoleEnum] to String,
/// and [decode] dynamic data back to [RoleEnum].
class RoleEnumTypeTransformer {
  factory RoleEnumTypeTransformer() => _instance ??= const RoleEnumTypeTransformer._();

  const RoleEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(RoleEnum data) => data._value;

  /// Returns the instance of [RoleEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  RoleEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is RoleEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'OWNER': return RoleEnum.OWNER;
        case r'ADMIN': return RoleEnum.ADMIN;
        case r'EDITOR': return RoleEnum.EDITOR;
        case r'DEVELOPER': return RoleEnum.DEVELOPER;
        case r'ANALYST': return RoleEnum.ANALYST;
        case r'BILLING_MANAGER': return RoleEnum.BILLING_MANAGER;
        case r'VIEWER': return RoleEnum.VIEWER;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static RoleEnumTypeTransformer? _instance;
}

