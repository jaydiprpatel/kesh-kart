//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CustomizationCategory {
  /// Returns a new [CustomizationCategory] instance.
  CustomizationCategory({
    required this.id,
    this.projectId = 'default',
    required this.companyId,
    required this.branchId,
    this.outfitCategory,
    this.outfitSlug = '',
    required this.title,
    this.slug = '',
    this.displayOrder,
    this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  String id;

  String projectId;

  String companyId;

  String branchId;

  String? outfitCategory;

  String outfitSlug;

  String title;

  String slug;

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
  bool operator ==(Object other) => identical(this, other) || other is CustomizationCategory &&
    other.id == id &&
    other.projectId == projectId &&
    other.companyId == companyId &&
    other.branchId == branchId &&
    other.outfitCategory == outfitCategory &&
    other.outfitSlug == outfitSlug &&
    other.title == title &&
    other.slug == slug &&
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
    (outfitCategory == null ? 0 : outfitCategory!.hashCode) +
    (outfitSlug.hashCode) +
    (title.hashCode) +
    (slug.hashCode) +
    (displayOrder == null ? 0 : displayOrder!.hashCode) +
    (isActive == null ? 0 : isActive!.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'CustomizationCategory[id=$id, projectId=$projectId, companyId=$companyId, branchId=$branchId, outfitCategory=$outfitCategory, outfitSlug=$outfitSlug, title=$title, slug=$slug, displayOrder=$displayOrder, isActive=$isActive, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'project_id'] = this.projectId;
      json[r'company_id'] = this.companyId;
      json[r'branch_id'] = this.branchId;
    if (this.outfitCategory != null) {
      json[r'outfit_category'] = this.outfitCategory;
    } else {
      json[r'outfit_category'] = null;
    }
      json[r'outfit_slug'] = this.outfitSlug;
      json[r'title'] = this.title;
      json[r'slug'] = this.slug;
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

  /// Returns a new [CustomizationCategory] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CustomizationCategory? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "CustomizationCategory[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "CustomizationCategory[id]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "CustomizationCategory[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "CustomizationCategory[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'company_id'), 'Required key "CustomizationCategory[company_id]" is missing from JSON.');
        assert(json[r'company_id'] != null, 'Required key "CustomizationCategory[company_id]" has a null value in JSON.');
        assert(json.containsKey(r'branch_id'), 'Required key "CustomizationCategory[branch_id]" is missing from JSON.');
        assert(json[r'branch_id'] != null, 'Required key "CustomizationCategory[branch_id]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "CustomizationCategory[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "CustomizationCategory[title]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "CustomizationCategory[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "CustomizationCategory[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "CustomizationCategory[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "CustomizationCategory[updated_at]" has a null value in JSON.');
        return true;
      }());

      return CustomizationCategory(
        id: mapValueOfType<String>(json, r'id')!,
        projectId: mapValueOfType<String>(json, r'project_id')!,
        companyId: mapValueOfType<String>(json, r'company_id')!,
        branchId: mapValueOfType<String>(json, r'branch_id')!,
        outfitCategory: mapValueOfType<String>(json, r'outfit_category'),
        outfitSlug: mapValueOfType<String>(json, r'outfit_slug') ?? '',
        title: mapValueOfType<String>(json, r'title')!,
        slug: mapValueOfType<String>(json, r'slug') ?? '',
        displayOrder: mapValueOfType<int>(json, r'display_order'),
        isActive: mapValueOfType<bool>(json, r'is_active'),
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
      );
    }
    return null;
  }

  static List<CustomizationCategory> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CustomizationCategory>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CustomizationCategory.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CustomizationCategory> mapFromJson(dynamic json) {
    final map = <String, CustomizationCategory>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CustomizationCategory.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CustomizationCategory-objects as value to a dart map
  static Map<String, List<CustomizationCategory>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CustomizationCategory>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CustomizationCategory.listFromJson(entry.value, growable: growable,);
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

