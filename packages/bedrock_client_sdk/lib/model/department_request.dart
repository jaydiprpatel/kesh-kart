//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class DepartmentRequest {
  /// Returns a new [DepartmentRequest] instance.
  DepartmentRequest({
    required this.name,
    required this.organization,
  });

  String name;

  int organization;

  @override
  bool operator ==(Object other) => identical(this, other) || other is DepartmentRequest &&
    other.name == name &&
    other.organization == organization;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (name.hashCode) +
    (organization.hashCode);

  @override
  String toString() => 'DepartmentRequest[name=$name, organization=$organization]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'name'] = this.name;
      json[r'organization'] = this.organization;
    return json;
  }

  /// Returns a new [DepartmentRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static DepartmentRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'name'), 'Required key "DepartmentRequest[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "DepartmentRequest[name]" has a null value in JSON.');
        assert(json.containsKey(r'organization'), 'Required key "DepartmentRequest[organization]" is missing from JSON.');
        assert(json[r'organization'] != null, 'Required key "DepartmentRequest[organization]" has a null value in JSON.');
        return true;
      }());

      return DepartmentRequest(
        name: mapValueOfType<String>(json, r'name')!,
        organization: mapValueOfType<int>(json, r'organization')!,
      );
    }
    return null;
  }

  static List<DepartmentRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <DepartmentRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = DepartmentRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, DepartmentRequest> mapFromJson(dynamic json) {
    final map = <String, DepartmentRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = DepartmentRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of DepartmentRequest-objects as value to a dart map
  static Map<String, List<DepartmentRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<DepartmentRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = DepartmentRequest.listFromJson(entry.value, growable: growable,);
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

