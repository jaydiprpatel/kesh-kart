//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CustomRoleRequest {
  /// Returns a new [CustomRoleRequest] instance.
  CustomRoleRequest({
    required this.name,
    this.permissions,
    required this.workspace,
  });

  String name;

  Object? permissions;

  int workspace;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CustomRoleRequest &&
    other.name == name &&
    other.permissions == permissions &&
    other.workspace == workspace;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (name.hashCode) +
    (permissions == null ? 0 : permissions!.hashCode) +
    (workspace.hashCode);

  @override
  String toString() => 'CustomRoleRequest[name=$name, permissions=$permissions, workspace=$workspace]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'name'] = this.name;
    if (this.permissions != null) {
      json[r'permissions'] = this.permissions;
    } else {
      json[r'permissions'] = null;
    }
      json[r'workspace'] = this.workspace;
    return json;
  }

  /// Returns a new [CustomRoleRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CustomRoleRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'name'), 'Required key "CustomRoleRequest[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "CustomRoleRequest[name]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "CustomRoleRequest[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "CustomRoleRequest[workspace]" has a null value in JSON.');
        return true;
      }());

      return CustomRoleRequest(
        name: mapValueOfType<String>(json, r'name')!,
        permissions: mapValueOfType<Object>(json, r'permissions'),
        workspace: mapValueOfType<int>(json, r'workspace')!,
      );
    }
    return null;
  }

  static List<CustomRoleRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CustomRoleRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CustomRoleRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CustomRoleRequest> mapFromJson(dynamic json) {
    final map = <String, CustomRoleRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CustomRoleRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CustomRoleRequest-objects as value to a dart map
  static Map<String, List<CustomRoleRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CustomRoleRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CustomRoleRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
    'workspace',
  };
}

