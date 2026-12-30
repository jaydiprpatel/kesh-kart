//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CustomizationCategoryRequest {
  /// Returns a new [CustomizationCategoryRequest] instance.
  CustomizationCategoryRequest({
    this.outfitCategory,
    this.outfitSlug = '',
    required this.title,
    this.slug = '',
    this.displayOrder,
    this.isActive,
  });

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

  @override
  bool operator ==(Object other) => identical(this, other) || other is CustomizationCategoryRequest &&
    other.outfitCategory == outfitCategory &&
    other.outfitSlug == outfitSlug &&
    other.title == title &&
    other.slug == slug &&
    other.displayOrder == displayOrder &&
    other.isActive == isActive;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (outfitCategory == null ? 0 : outfitCategory!.hashCode) +
    (outfitSlug.hashCode) +
    (title.hashCode) +
    (slug.hashCode) +
    (displayOrder == null ? 0 : displayOrder!.hashCode) +
    (isActive == null ? 0 : isActive!.hashCode);

  @override
  String toString() => 'CustomizationCategoryRequest[outfitCategory=$outfitCategory, outfitSlug=$outfitSlug, title=$title, slug=$slug, displayOrder=$displayOrder, isActive=$isActive]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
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
    return json;
  }

  /// Returns a new [CustomizationCategoryRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CustomizationCategoryRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'title'), 'Required key "CustomizationCategoryRequest[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "CustomizationCategoryRequest[title]" has a null value in JSON.');
        return true;
      }());

      return CustomizationCategoryRequest(
        outfitCategory: mapValueOfType<String>(json, r'outfit_category'),
        outfitSlug: mapValueOfType<String>(json, r'outfit_slug') ?? '',
        title: mapValueOfType<String>(json, r'title')!,
        slug: mapValueOfType<String>(json, r'slug') ?? '',
        displayOrder: mapValueOfType<int>(json, r'display_order'),
        isActive: mapValueOfType<bool>(json, r'is_active'),
      );
    }
    return null;
  }

  static List<CustomizationCategoryRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CustomizationCategoryRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CustomizationCategoryRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CustomizationCategoryRequest> mapFromJson(dynamic json) {
    final map = <String, CustomizationCategoryRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CustomizationCategoryRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CustomizationCategoryRequest-objects as value to a dart map
  static Map<String, List<CustomizationCategoryRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CustomizationCategoryRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CustomizationCategoryRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'title',
  };
}

