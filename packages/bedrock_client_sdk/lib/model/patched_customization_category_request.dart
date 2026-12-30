//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PatchedCustomizationCategoryRequest {
  /// Returns a new [PatchedCustomizationCategoryRequest] instance.
  PatchedCustomizationCategoryRequest({
    this.outfitCategory,
    this.outfitSlug = '',
    this.title,
    this.slug = '',
    this.displayOrder,
    this.isActive,
  });

  String? outfitCategory;

  String outfitSlug;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? title;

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
  bool operator ==(Object other) => identical(this, other) || other is PatchedCustomizationCategoryRequest &&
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
    (title == null ? 0 : title!.hashCode) +
    (slug.hashCode) +
    (displayOrder == null ? 0 : displayOrder!.hashCode) +
    (isActive == null ? 0 : isActive!.hashCode);

  @override
  String toString() => 'PatchedCustomizationCategoryRequest[outfitCategory=$outfitCategory, outfitSlug=$outfitSlug, title=$title, slug=$slug, displayOrder=$displayOrder, isActive=$isActive]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.outfitCategory != null) {
      json[r'outfit_category'] = this.outfitCategory;
    } else {
      json[r'outfit_category'] = null;
    }
      json[r'outfit_slug'] = this.outfitSlug;
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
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

  /// Returns a new [PatchedCustomizationCategoryRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PatchedCustomizationCategoryRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return PatchedCustomizationCategoryRequest(
        outfitCategory: mapValueOfType<String>(json, r'outfit_category'),
        outfitSlug: mapValueOfType<String>(json, r'outfit_slug') ?? '',
        title: mapValueOfType<String>(json, r'title'),
        slug: mapValueOfType<String>(json, r'slug') ?? '',
        displayOrder: mapValueOfType<int>(json, r'display_order'),
        isActive: mapValueOfType<bool>(json, r'is_active'),
      );
    }
    return null;
  }

  static List<PatchedCustomizationCategoryRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PatchedCustomizationCategoryRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PatchedCustomizationCategoryRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PatchedCustomizationCategoryRequest> mapFromJson(dynamic json) {
    final map = <String, PatchedCustomizationCategoryRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PatchedCustomizationCategoryRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PatchedCustomizationCategoryRequest-objects as value to a dart map
  static Map<String, List<PatchedCustomizationCategoryRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PatchedCustomizationCategoryRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PatchedCustomizationCategoryRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

