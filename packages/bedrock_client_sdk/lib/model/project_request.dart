//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ProjectRequest {
  /// Returns a new [ProjectRequest] instance.
  ProjectRequest({
    required this.name,
    this.environment,
    required this.organization,
  });

  String name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  ProjectEnvironmentEnum? environment;

  int organization;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ProjectRequest &&
    other.name == name &&
    other.environment == environment &&
    other.organization == organization;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (name.hashCode) +
    (environment == null ? 0 : environment!.hashCode) +
    (organization.hashCode);

  @override
  String toString() => 'ProjectRequest[name=$name, environment=$environment, organization=$organization]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'name'] = this.name;
    if (this.environment != null) {
      json[r'environment'] = this.environment;
    } else {
      json[r'environment'] = null;
    }
      json[r'organization'] = this.organization;
    return json;
  }

  /// Returns a new [ProjectRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ProjectRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'name'), 'Required key "ProjectRequest[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "ProjectRequest[name]" has a null value in JSON.');
        assert(json.containsKey(r'organization'), 'Required key "ProjectRequest[organization]" is missing from JSON.');
        assert(json[r'organization'] != null, 'Required key "ProjectRequest[organization]" has a null value in JSON.');
        return true;
      }());

      return ProjectRequest(
        name: mapValueOfType<String>(json, r'name')!,
        environment: ProjectEnvironmentEnum.fromJson(json[r'environment']),
        organization: mapValueOfType<int>(json, r'organization')!,
      );
    }
    return null;
  }

  static List<ProjectRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ProjectRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ProjectRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ProjectRequest> mapFromJson(dynamic json) {
    final map = <String, ProjectRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ProjectRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ProjectRequest-objects as value to a dart map
  static Map<String, List<ProjectRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ProjectRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ProjectRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
    'organization',
  };
}

