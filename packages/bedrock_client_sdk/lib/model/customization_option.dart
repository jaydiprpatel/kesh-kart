//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CustomizationOption {
  /// Returns a new [CustomizationOption] instance.
  CustomizationOption({
    required this.id,
    this.projectId = 'default',
    required this.companyId,
    required this.branchId,
    this.category,
    this.categorySlug = '',
    this.categoryTitle = '',
    required this.title,
    this.description,
    this.imageUrl,
    this.extraPrice,
    this.isActive,
    this.displayOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  String id;

  String projectId;

  String companyId;

  String branchId;

  String? category;

  String categorySlug;

  String categoryTitle;

  String title;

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

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  double? extraPrice;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isActive;

  /// Minimum value: -9223372036854775808
  /// Maximum value: 9223372036854775807
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? displayOrder;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CustomizationOption &&
    other.id == id &&
    other.projectId == projectId &&
    other.companyId == companyId &&
    other.branchId == branchId &&
    other.category == category &&
    other.categorySlug == categorySlug &&
    other.categoryTitle == categoryTitle &&
    other.title == title &&
    other.description == description &&
    other.imageUrl == imageUrl &&
    other.extraPrice == extraPrice &&
    other.isActive == isActive &&
    other.displayOrder == displayOrder &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (projectId.hashCode) +
    (companyId.hashCode) +
    (branchId.hashCode) +
    (category == null ? 0 : category!.hashCode) +
    (categorySlug.hashCode) +
    (categoryTitle.hashCode) +
    (title.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (imageUrl == null ? 0 : imageUrl!.hashCode) +
    (extraPrice == null ? 0 : extraPrice!.hashCode) +
    (isActive == null ? 0 : isActive!.hashCode) +
    (displayOrder == null ? 0 : displayOrder!.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'CustomizationOption[id=$id, projectId=$projectId, companyId=$companyId, branchId=$branchId, category=$category, categorySlug=$categorySlug, categoryTitle=$categoryTitle, title=$title, description=$description, imageUrl=$imageUrl, extraPrice=$extraPrice, isActive=$isActive, displayOrder=$displayOrder, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'project_id'] = this.projectId;
      json[r'company_id'] = this.companyId;
      json[r'branch_id'] = this.branchId;
    if (this.category != null) {
      json[r'category'] = this.category;
    } else {
      json[r'category'] = null;
    }
      json[r'category_slug'] = this.categorySlug;
      json[r'category_title'] = this.categoryTitle;
      json[r'title'] = this.title;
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
    if (this.extraPrice != null) {
      json[r'extra_price'] = this.extraPrice;
    } else {
      json[r'extra_price'] = null;
    }
    if (this.isActive != null) {
      json[r'is_active'] = this.isActive;
    } else {
      json[r'is_active'] = null;
    }
    if (this.displayOrder != null) {
      json[r'display_order'] = this.displayOrder;
    } else {
      json[r'display_order'] = null;
    }
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [CustomizationOption] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CustomizationOption? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "CustomizationOption[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "CustomizationOption[id]" has a null value in JSON.');
        assert(json.containsKey(r'project_id'), 'Required key "CustomizationOption[project_id]" is missing from JSON.');
        assert(json[r'project_id'] != null, 'Required key "CustomizationOption[project_id]" has a null value in JSON.');
        assert(json.containsKey(r'company_id'), 'Required key "CustomizationOption[company_id]" is missing from JSON.');
        assert(json[r'company_id'] != null, 'Required key "CustomizationOption[company_id]" has a null value in JSON.');
        assert(json.containsKey(r'branch_id'), 'Required key "CustomizationOption[branch_id]" is missing from JSON.');
        assert(json[r'branch_id'] != null, 'Required key "CustomizationOption[branch_id]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "CustomizationOption[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "CustomizationOption[title]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "CustomizationOption[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "CustomizationOption[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "CustomizationOption[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "CustomizationOption[updated_at]" has a null value in JSON.');
        return true;
      }());

      return CustomizationOption(
        id: mapValueOfType<String>(json, r'id')!,
        projectId: mapValueOfType<String>(json, r'project_id')!,
        companyId: mapValueOfType<String>(json, r'company_id')!,
        branchId: mapValueOfType<String>(json, r'branch_id')!,
        category: mapValueOfType<String>(json, r'category'),
        categorySlug: mapValueOfType<String>(json, r'category_slug') ?? '',
        categoryTitle: mapValueOfType<String>(json, r'category_title') ?? '',
        title: mapValueOfType<String>(json, r'title')!,
        description: mapValueOfType<String>(json, r'description'),
        imageUrl: mapValueOfType<String>(json, r'image_url'),
        extraPrice: mapValueOfType<double>(json, r'extra_price'),
        isActive: mapValueOfType<bool>(json, r'is_active'),
        displayOrder: mapValueOfType<int>(json, r'display_order'),
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
      );
    }
    return null;
  }

  static List<CustomizationOption> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CustomizationOption>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CustomizationOption.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CustomizationOption> mapFromJson(dynamic json) {
    final map = <String, CustomizationOption>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CustomizationOption.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CustomizationOption-objects as value to a dart map
  static Map<String, List<CustomizationOption>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CustomizationOption>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CustomizationOption.listFromJson(entry.value, growable: growable,);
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

