//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class InstalledAppRequest {
  /// Returns a new [InstalledAppRequest] instance.
  InstalledAppRequest({
    this.enabled,
    this.credentialsJson,
    this.status,
    this.lastSync,
    required this.workspace,
    required this.app,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? enabled;

  Object? credentialsJson;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  DateTime? lastSync;

  int workspace;

  int app;

  @override
  bool operator ==(Object other) => identical(this, other) || other is InstalledAppRequest &&
    other.enabled == enabled &&
    other.credentialsJson == credentialsJson &&
    other.status == status &&
    other.lastSync == lastSync &&
    other.workspace == workspace &&
    other.app == app;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (enabled == null ? 0 : enabled!.hashCode) +
    (credentialsJson == null ? 0 : credentialsJson!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (lastSync == null ? 0 : lastSync!.hashCode) +
    (workspace.hashCode) +
    (app.hashCode);

  @override
  String toString() => 'InstalledAppRequest[enabled=$enabled, credentialsJson=$credentialsJson, status=$status, lastSync=$lastSync, workspace=$workspace, app=$app]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.enabled != null) {
      json[r'enabled'] = this.enabled;
    } else {
      json[r'enabled'] = null;
    }
    if (this.credentialsJson != null) {
      json[r'credentials_json'] = this.credentialsJson;
    } else {
      json[r'credentials_json'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.lastSync != null) {
      json[r'last_sync'] = this.lastSync!.toUtc().toIso8601String();
    } else {
      json[r'last_sync'] = null;
    }
      json[r'workspace'] = this.workspace;
      json[r'app'] = this.app;
    return json;
  }

  /// Returns a new [InstalledAppRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InstalledAppRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'workspace'), 'Required key "InstalledAppRequest[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "InstalledAppRequest[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'app'), 'Required key "InstalledAppRequest[app]" is missing from JSON.');
        assert(json[r'app'] != null, 'Required key "InstalledAppRequest[app]" has a null value in JSON.');
        return true;
      }());

      return InstalledAppRequest(
        enabled: mapValueOfType<bool>(json, r'enabled'),
        credentialsJson: mapValueOfType<Object>(json, r'credentials_json'),
        status: mapValueOfType<String>(json, r'status'),
        lastSync: mapDateTime(json, r'last_sync', r''),
        workspace: mapValueOfType<int>(json, r'workspace')!,
        app: mapValueOfType<int>(json, r'app')!,
      );
    }
    return null;
  }

  static List<InstalledAppRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InstalledAppRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InstalledAppRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InstalledAppRequest> mapFromJson(dynamic json) {
    final map = <String, InstalledAppRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InstalledAppRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InstalledAppRequest-objects as value to a dart map
  static Map<String, List<InstalledAppRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InstalledAppRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InstalledAppRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'workspace',
    'app',
  };
}

