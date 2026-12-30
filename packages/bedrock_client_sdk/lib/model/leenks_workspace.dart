//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class LeenksWorkspace {
  /// Returns a new [LeenksWorkspace] instance.
  LeenksWorkspace({
    required this.id,
    required this.name,
    required this.slug,
    required this.isDefault,
    this.logo,
    this.description,
    this.timezone,
    this.country,
    required this.storageUsed,
    required this.plan,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;

  String name;

  String slug;

  bool isDefault;

  String? logo;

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
  String? timezone;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? country;

  int storageUsed;

  String plan;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is LeenksWorkspace &&
    other.id == id &&
    other.name == name &&
    other.slug == slug &&
    other.isDefault == isDefault &&
    other.logo == logo &&
    other.description == description &&
    other.timezone == timezone &&
    other.country == country &&
    other.storageUsed == storageUsed &&
    other.plan == plan &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (name.hashCode) +
    (slug.hashCode) +
    (isDefault.hashCode) +
    (logo == null ? 0 : logo!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (timezone == null ? 0 : timezone!.hashCode) +
    (country == null ? 0 : country!.hashCode) +
    (storageUsed.hashCode) +
    (plan.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'LeenksWorkspace[id=$id, name=$name, slug=$slug, isDefault=$isDefault, logo=$logo, description=$description, timezone=$timezone, country=$country, storageUsed=$storageUsed, plan=$plan, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'name'] = this.name;
      json[r'slug'] = this.slug;
      json[r'is_default'] = this.isDefault;
    if (this.logo != null) {
      json[r'logo'] = this.logo;
    } else {
      json[r'logo'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.timezone != null) {
      json[r'timezone'] = this.timezone;
    } else {
      json[r'timezone'] = null;
    }
    if (this.country != null) {
      json[r'country'] = this.country;
    } else {
      json[r'country'] = null;
    }
      json[r'storage_used'] = this.storageUsed;
      json[r'plan'] = this.plan;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [LeenksWorkspace] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static LeenksWorkspace? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "LeenksWorkspace[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "LeenksWorkspace[id]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "LeenksWorkspace[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "LeenksWorkspace[name]" has a null value in JSON.');
        assert(json.containsKey(r'slug'), 'Required key "LeenksWorkspace[slug]" is missing from JSON.');
        assert(json[r'slug'] != null, 'Required key "LeenksWorkspace[slug]" has a null value in JSON.');
        assert(json.containsKey(r'is_default'), 'Required key "LeenksWorkspace[is_default]" is missing from JSON.');
        assert(json[r'is_default'] != null, 'Required key "LeenksWorkspace[is_default]" has a null value in JSON.');
        assert(json.containsKey(r'storage_used'), 'Required key "LeenksWorkspace[storage_used]" is missing from JSON.');
        assert(json[r'storage_used'] != null, 'Required key "LeenksWorkspace[storage_used]" has a null value in JSON.');
        assert(json.containsKey(r'plan'), 'Required key "LeenksWorkspace[plan]" is missing from JSON.');
        assert(json[r'plan'] != null, 'Required key "LeenksWorkspace[plan]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "LeenksWorkspace[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "LeenksWorkspace[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "LeenksWorkspace[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "LeenksWorkspace[updated_at]" has a null value in JSON.');
        return true;
      }());

      return LeenksWorkspace(
        id: mapValueOfType<int>(json, r'id')!,
        name: mapValueOfType<String>(json, r'name')!,
        slug: mapValueOfType<String>(json, r'slug')!,
        isDefault: mapValueOfType<bool>(json, r'is_default')!,
        logo: mapValueOfType<String>(json, r'logo'),
        description: mapValueOfType<String>(json, r'description'),
        timezone: mapValueOfType<String>(json, r'timezone'),
        country: mapValueOfType<String>(json, r'country'),
        storageUsed: mapValueOfType<int>(json, r'storage_used')!,
        plan: mapValueOfType<String>(json, r'plan')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
      );
    }
    return null;
  }

  static List<LeenksWorkspace> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <LeenksWorkspace>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = LeenksWorkspace.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, LeenksWorkspace> mapFromJson(dynamic json) {
    final map = <String, LeenksWorkspace>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = LeenksWorkspace.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of LeenksWorkspace-objects as value to a dart map
  static Map<String, List<LeenksWorkspace>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<LeenksWorkspace>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = LeenksWorkspace.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'name',
    'slug',
    'is_default',
    'storage_used',
    'plan',
    'created_at',
    'updated_at',
  };
}

