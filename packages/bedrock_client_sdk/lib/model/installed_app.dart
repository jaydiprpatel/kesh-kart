//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class InstalledApp {
  /// Returns a new [InstalledApp] instance.
  InstalledApp({
    required this.id,
    required this.appDetails,
    required this.createdAt,
    required this.updatedAt,
    this.enabled,
    this.credentialsJson,
    this.status,
    this.lastSync,
    required this.workspace,
    required this.app,
  });

  int id;

  IntegrationApp appDetails;

  DateTime createdAt;

  DateTime updatedAt;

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
  bool operator ==(Object other) => identical(this, other) || other is InstalledApp &&
    other.id == id &&
    other.appDetails == appDetails &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.enabled == enabled &&
    other.credentialsJson == credentialsJson &&
    other.status == status &&
    other.lastSync == lastSync &&
    other.workspace == workspace &&
    other.app == app;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (appDetails.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (enabled == null ? 0 : enabled!.hashCode) +
    (credentialsJson == null ? 0 : credentialsJson!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (lastSync == null ? 0 : lastSync!.hashCode) +
    (workspace.hashCode) +
    (app.hashCode);

  @override
  String toString() => 'InstalledApp[id=$id, appDetails=$appDetails, createdAt=$createdAt, updatedAt=$updatedAt, enabled=$enabled, credentialsJson=$credentialsJson, status=$status, lastSync=$lastSync, workspace=$workspace, app=$app]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'app_details'] = this.appDetails;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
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

  /// Returns a new [InstalledApp] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static InstalledApp? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "InstalledApp[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "InstalledApp[id]" has a null value in JSON.');
        assert(json.containsKey(r'app_details'), 'Required key "InstalledApp[app_details]" is missing from JSON.');
        assert(json[r'app_details'] != null, 'Required key "InstalledApp[app_details]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "InstalledApp[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "InstalledApp[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "InstalledApp[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "InstalledApp[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "InstalledApp[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "InstalledApp[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'app'), 'Required key "InstalledApp[app]" is missing from JSON.');
        assert(json[r'app'] != null, 'Required key "InstalledApp[app]" has a null value in JSON.');
        return true;
      }());

      return InstalledApp(
        id: mapValueOfType<int>(json, r'id')!,
        appDetails: IntegrationApp.fromJson(json[r'app_details'])!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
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

  static List<InstalledApp> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <InstalledApp>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = InstalledApp.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, InstalledApp> mapFromJson(dynamic json) {
    final map = <String, InstalledApp>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = InstalledApp.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of InstalledApp-objects as value to a dart map
  static Map<String, List<InstalledApp>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<InstalledApp>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = InstalledApp.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'app_details',
    'created_at',
    'updated_at',
    'workspace',
    'app',
  };
}

