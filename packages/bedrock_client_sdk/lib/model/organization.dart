//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Organization {
  /// Returns a new [Organization] instance.
  Organization({
    required this.id,
    required this.ownerName,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    required this.owner,
  });

  int id;

  String ownerName;

  DateTime createdAt;

  DateTime updatedAt;

  String name;

  String owner;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Organization &&
    other.id == id &&
    other.ownerName == ownerName &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.name == name &&
    other.owner == owner;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (ownerName.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (name.hashCode) +
    (owner.hashCode);

  @override
  String toString() => 'Organization[id=$id, ownerName=$ownerName, createdAt=$createdAt, updatedAt=$updatedAt, name=$name, owner=$owner]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'owner_name'] = this.ownerName;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
      json[r'name'] = this.name;
      json[r'owner'] = this.owner;
    return json;
  }

  /// Returns a new [Organization] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Organization? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "Organization[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "Organization[id]" has a null value in JSON.');
        assert(json.containsKey(r'owner_name'), 'Required key "Organization[owner_name]" is missing from JSON.');
        assert(json[r'owner_name'] != null, 'Required key "Organization[owner_name]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "Organization[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "Organization[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "Organization[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "Organization[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "Organization[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "Organization[name]" has a null value in JSON.');
        assert(json.containsKey(r'owner'), 'Required key "Organization[owner]" is missing from JSON.');
        assert(json[r'owner'] != null, 'Required key "Organization[owner]" has a null value in JSON.');
        return true;
      }());

      return Organization(
        id: mapValueOfType<int>(json, r'id')!,
        ownerName: mapValueOfType<String>(json, r'owner_name')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
        name: mapValueOfType<String>(json, r'name')!,
        owner: mapValueOfType<String>(json, r'owner')!,
      );
    }
    return null;
  }

  static List<Organization> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Organization>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Organization.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Organization> mapFromJson(dynamic json) {
    final map = <String, Organization>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Organization.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Organization-objects as value to a dart map
  static Map<String, List<Organization>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Organization>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Organization.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'owner_name',
    'created_at',
    'updated_at',
    'name',
    'owner',
  };
}

