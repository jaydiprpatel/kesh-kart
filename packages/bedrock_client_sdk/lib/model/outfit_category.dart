//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class OutfitCategory {
  /// Returns a new [OutfitCategory] instance.
  OutfitCategory({
    required this.id,
    this.projectId = 'default',
    required this.companyId,
    required this.branchId,
    required this.title,
    this.slug = '',
    this.description,
    this.imageUrl,
    this.displayOrder,
    this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  String id;

  String projectId;

  String companyId;

  String branchId;

  String title;

  String slug;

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
  String? imageUrl;

  /// Minimum value: -9223372036854775808
  /// Maximum value: 9223372036854775807
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? displayOrder;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isActive;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is OutfitCategory &&
    other.id == id &&
    other.projectId == projectId &&
    other.companyId == companyId &&
    other.branchId == branchId &&
    other.title == title &&
    other.slug == slug &&
    other.description == description &&
    other.imageUrl == imageUrl &&
    other.displayOrder == displayOrder &&
    other.isActive == isActive &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (projectId.hashCode) +
    (companyId.hashCode) +
    (branchId.hashCode) +
    (title.hashCode) +
    (slug.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (imageUrl == null ? 0 : imageUrl!.hashCode) +
    (displayOrder == null ? 0 : displayOrder!.hashCode) +
    (isActive == null ? 0 : isActive!.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'OutfitCategory[id=$id, projectId=$projectId, companyId=$companyId, branchId=$branchId, title=$title, slug=$slug, description=$description, imageUrl=$imageUrl, displayOrder=$displayOrder, isActive=$isActive, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'project_id'] = this.projectId;
      json[r'company_id'] = this.companyId;
      json[r'branch_id'] = this.branchId;
      json[r'title'] = this.title;
      json[r'slug'] = this.slug;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.imageUrl != null) {
      json[r'image_url'] = this.imageUrl;
    } else {
      json[r'image_url'] = null;
    }
    if (this.displayOrder != null) {
      json[r'display_order'] = this.displayOrder;
    } else {
      json[r'display_order'] = null;
    }
    if (this.isActive != null) {
      json[r'is_active'] = this.isActive;
    } else {
      json[r'is_active'] = null;
    }
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [OutfitCategory] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static OutfitCategory? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "OutfitCategory[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "OutfitCategory[id]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "OutfitCategory[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "OutfitCategory[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'company_id'), 'Required key "OutfitCategory[company_id]" is missing from JSON.');
        assert(json[r'company_id'] != null, 'Required key "OutfitCategory[company_id]" has a null value in JSON.');
        assert(json.containsKey(r'branch_id'), 'Required key "OutfitCategory[branch_id]" is missing from JSON.');
        assert(json[r'branch_id'] != null, 'Required key "OutfitCategory[branch_id]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "OutfitCategory[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "OutfitCategory[title]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "OutfitCategory[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "OutfitCategory[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "OutfitCategory[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "OutfitCategory[updated_at]" has a null value in JSON.');
        return true;
      }());

      return OutfitCategory(
        id: mapValueOfType<String>(json, r'id')!,
        projectId: mapValueOfType<String>(json, r'project_id')!,
        companyId: mapValueOfType<String>(json, r'company_id')!,
        branchId: mapValueOfType<String>(json, r'branch_id')!,
        title: mapValueOfType<String>(json, r'title')!,
        slug: mapValueOfType<String>(json, r'slug') ?? '',
        description: mapValueOfType<String>(json, r'description'),
        imageUrl: mapValueOfType<String>(json, r'image_url'),
        displayOrder: mapValueOfType<int>(json, r'display_order'),
        isActive: mapValueOfType<bool>(json, r'is_active'),
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
      );
    }
    return null;
  }

  static List<OutfitCategory> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <OutfitCategory>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = OutfitCategory.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, OutfitCategory> mapFromJson(dynamic json) {
    final map = <String, OutfitCategory>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = OutfitCategory.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of OutfitCategory-objects as value to a dart map
  static Map<String, List<OutfitCategory>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<OutfitCategory>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = OutfitCategory.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'project_id',
    'company_id',
    'branch_id',
    'title',
    'created_at',
    'updated_at',
  };
}

