//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SupportCategory {
  /// Returns a new [SupportCategory] instance.
  SupportCategory({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    this.description,
    this.isActive,
  });

  int id;

  DateTime createdAt;

  DateTime updatedAt;

  String name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isActive;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SupportCategory &&
    other.id == id &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.name == name &&
    other.description == description &&
    other.isActive == isActive;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (name.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (isActive == null ? 0 : isActive!.hashCode);

  @override
  String toString() => 'SupportCategory[id=$id, createdAt=$createdAt, updatedAt=$updatedAt, name=$name, description=$description, isActive=$isActive]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
      json[r'name'] = this.name;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.isActive != null) {
      json[r'is_active'] = this.isActive;
    } else {
      json[r'is_active'] = null;
    }
    return json;
  }

  /// Returns a new [SupportCategory] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SupportCategory? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "SupportCategory[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "SupportCategory[id]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "SupportCategory[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "SupportCategory[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "SupportCategory[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "SupportCategory[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "SupportCategory[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "SupportCategory[name]" has a null value in JSON.');
        return true;
      }());

      return SupportCategory(
        id: mapValueOfType<int>(json, r'id')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
        name: mapValueOfType<String>(json, r'name')!,
        description: mapValueOfType<String>(json, r'description'),
        isActive: mapValueOfType<bool>(json, r'is_active'),
      );
    }
    return null;
  }

  static List<SupportCategory> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SupportCategory>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SupportCategory.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SupportCategory> mapFromJson(dynamic json) {
    final map = <String, SupportCategory>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SupportCategory.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SupportCategory-objects as value to a dart map
  static Map<String, List<SupportCategory>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SupportCategory>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SupportCategory.listFromJson(entry.value, growable: growable,);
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
  };
}

