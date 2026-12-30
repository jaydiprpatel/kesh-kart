//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SecretItem {
  /// Returns a new [SecretItem] instance.
  SecretItem({
    required this.id,
    required this.workspace,
    required this.name,
    this.expirationAt,
    this.rotationDays,
    required this.lastRotated,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;

  int workspace;

  String name;

  DateTime? expirationAt;

  /// Minimum value: -9223372036854775808
  /// Maximum value: 9223372036854775807
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? rotationDays;

  DateTime lastRotated;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SecretItem &&
    other.id == id &&
    other.workspace == workspace &&
    other.name == name &&
    other.expirationAt == expirationAt &&
    other.rotationDays == rotationDays &&
    other.lastRotated == lastRotated &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (workspace.hashCode) +
    (name.hashCode) +
    (expirationAt == null ? 0 : expirationAt!.hashCode) +
    (rotationDays == null ? 0 : rotationDays!.hashCode) +
    (lastRotated.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'SecretItem[id=$id, workspace=$workspace, name=$name, expirationAt=$expirationAt, rotationDays=$rotationDays, lastRotated=$lastRotated, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'workspace'] = this.workspace;
      json[r'name'] = this.name;
    if (this.expirationAt != null) {
      json[r'expiration_at'] = this.expirationAt!.toUtc().toIso8601String();
    } else {
      json[r'expiration_at'] = null;
    }
    if (this.rotationDays != null) {
      json[r'rotation_days'] = this.rotationDays;
    } else {
      json[r'rotation_days'] = null;
    }
      json[r'last_rotated'] = this.lastRotated.toUtc().toIso8601String();
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [SecretItem] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SecretItem? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "SecretItem[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "SecretItem[id]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "SecretItem[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "SecretItem[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "SecretItem[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "SecretItem[name]" has a null value in JSON.');
        assert(json.containsKey(r'last_rotated'), 'Required key "SecretItem[last_rotated]" is missing from JSON.');
        assert(json[r'last_rotated'] != null, 'Required key "SecretItem[last_rotated]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "SecretItem[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "SecretItem[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "SecretItem[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "SecretItem[updated_at]" has a null value in JSON.');
        return true;
      }());

      return SecretItem(
        id: mapValueOfType<int>(json, r'id')!,
        workspace: mapValueOfType<int>(json, r'workspace')!,
        name: mapValueOfType<String>(json, r'name')!,
        expirationAt: mapDateTime(json, r'expiration_at', r''),
        rotationDays: mapValueOfType<int>(json, r'rotation_days'),
        lastRotated: mapDateTime(json, r'last_rotated', r'')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
      );
    }
    return null;
  }

  static List<SecretItem> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SecretItem>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SecretItem.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SecretItem> mapFromJson(dynamic json) {
    final map = <String, SecretItem>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SecretItem.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SecretItem-objects as value to a dart map
  static Map<String, List<SecretItem>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SecretItem>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SecretItem.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'workspace',
    'name',
    'last_rotated',
    'created_at',
    'updated_at',
  };
}

