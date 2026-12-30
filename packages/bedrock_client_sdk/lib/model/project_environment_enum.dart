//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `DEVELOPMENT` - Development * `STAGING` - Staging * `PRODUCTION` - Production
enum ProjectEnvironmentEnum {
  DEVELOPMENT._(r'DEVELOPMENT'),
  STAGING._(r'STAGING'),
  PRODUCTION._(r'PRODUCTION'),
  ;

  /// Instantiate a new enum with the provided value.
  const ProjectEnvironmentEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [ProjectEnvironmentEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static ProjectEnvironmentEnum? fromJson(dynamic value) => ProjectEnvironmentEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [ProjectEnvironmentEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<ProjectEnvironmentEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ProjectEnvironmentEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ProjectEnvironmentEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [ProjectEnvironmentEnum] to String,
/// and [decode] dynamic data back to [ProjectEnvironmentEnum].
class ProjectEnvironmentEnumTypeTransformer {
  factory ProjectEnvironmentEnumTypeTransformer() => _instance ??= const ProjectEnvironmentEnumTypeTransformer._();

  const ProjectEnvironmentEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(ProjectEnvironmentEnum data) => data._value;

  /// Returns the instance of [ProjectEnvironmentEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  ProjectEnvironmentEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is ProjectEnvironmentEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'DEVELOPMENT': return ProjectEnvironmentEnum.DEVELOPMENT;
        case r'STAGING': return ProjectEnvironmentEnum.STAGING;
        case r'PRODUCTION': return ProjectEnvironmentEnum.PRODUCTION;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static ProjectEnvironmentEnumTypeTransformer? _instance;
}

