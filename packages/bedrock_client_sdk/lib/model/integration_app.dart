//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class IntegrationApp {
  /// Returns a new [IntegrationApp] instance.
  IntegrationApp({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    required this.description,
    required this.category,
    this.official,
    this.oauthUrl,
    this.status,
  });

  int id;

  DateTime createdAt;

  DateTime updatedAt;

  String name;

  String description;

  String category;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? official;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  IntegrationAppOauthUrl? oauthUrl;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  @override
  bool operator ==(Object other) => identical(this, other) || other is IntegrationApp &&
    other.id == id &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.name == name &&
    other.description == description &&
    other.category == category &&
    other.official == official &&
    other.oauthUrl == oauthUrl &&
    other.status == status;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (name.hashCode) +
    (description.hashCode) +
    (category.hashCode) +
    (official == null ? 0 : official!.hashCode) +
    (oauthUrl == null ? 0 : oauthUrl!.hashCode) +
    (status == null ? 0 : status!.hashCode);

  @override
  String toString() => 'IntegrationApp[id=$id, createdAt=$createdAt, updatedAt=$updatedAt, name=$name, description=$description, category=$category, official=$official, oauthUrl=$oauthUrl, status=$status]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
      json[r'name'] = this.name;
      json[r'description'] = this.description;
      json[r'category'] = this.category;
    if (this.official != null) {
      json[r'official'] = this.official;
    } else {
      json[r'official'] = null;
    }
    if (this.oauthUrl != null) {
      json[r'oauth_url'] = this.oauthUrl;
    } else {
      json[r'oauth_url'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    return json;
  }

  /// Returns a new [IntegrationApp] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static IntegrationApp? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "IntegrationApp[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "IntegrationApp[id]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "IntegrationApp[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "IntegrationApp[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "IntegrationApp[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "IntegrationApp[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "IntegrationApp[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "IntegrationApp[name]" has a null value in JSON.');
        assert(json.containsKey(r'description'), 'Required key "IntegrationApp[description]" is missing from JSON.');
        assert(json[r'description'] != null, 'Required key "IntegrationApp[description]" has a null value in JSON.');
        assert(json.containsKey(r'category'), 'Required key "IntegrationApp[category]" is missing from JSON.');
        assert(json[r'category'] != null, 'Required key "IntegrationApp[category]" has a null value in JSON.');
        return true;
      }());

      return IntegrationApp(
        id: mapValueOfType<int>(json, r'id')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
        name: mapValueOfType<String>(json, r'name')!,
        description: mapValueOfType<String>(json, r'description')!,
        category: mapValueOfType<String>(json, r'category')!,
        official: mapValueOfType<bool>(json, r'official'),
        oauthUrl: IntegrationAppOauthUrl.fromJson(json[r'oauth_url']),
        status: mapValueOfType<String>(json, r'status'),
      );
    }
    return null;
  }

  static List<IntegrationApp> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <IntegrationApp>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = IntegrationApp.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, IntegrationApp> mapFromJson(dynamic json) {
    final map = <String, IntegrationApp>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = IntegrationApp.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of IntegrationApp-objects as value to a dart map
  static Map<String, List<IntegrationApp>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<IntegrationApp>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = IntegrationApp.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'created_at',
    'updated_at',
    'name',
    'description',
    'category',
  };
}

