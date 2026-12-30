//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PatchedCustomizationOptionRequest {
  /// Returns a new [PatchedCustomizationOptionRequest] instance.
  PatchedCustomizationOptionRequest({
    this.category,
    this.categorySlug = '',
    this.categoryTitle = '',
    this.title,
    this.description,
    this.imageUrl,
    this.extraPrice,
    this.isActive,
    this.displayOrder,
  });

  String? category;

  String categorySlug;

  String categoryTitle;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? title;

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

  @override
  bool operator ==(Object other) => identical(this, other) || other is PatchedCustomizationOptionRequest &&
    other.category == category &&
    other.categorySlug == categorySlug &&
    other.categoryTitle == categoryTitle &&
    other.title == title &&
    other.description == description &&
    other.imageUrl == imageUrl &&
    other.extraPrice == extraPrice &&
    other.isActive == isActive &&
    other.displayOrder == displayOrder;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (category == null ? 0 : category!.hashCode) +
    (categorySlug.hashCode) +
    (categoryTitle.hashCode) +
    (title == null ? 0 : title!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (imageUrl == null ? 0 : imageUrl!.hashCode) +
    (extraPrice == null ? 0 : extraPrice!.hashCode) +
    (isActive == null ? 0 : isActive!.hashCode) +
    (displayOrder == null ? 0 : displayOrder!.hashCode);

  @override
  String toString() => 'PatchedCustomizationOptionRequest[category=$category, categorySlug=$categorySlug, categoryTitle=$categoryTitle, title=$title, description=$description, imageUrl=$imageUrl, extraPrice=$extraPrice, isActive=$isActive, displayOrder=$displayOrder]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.category != null) {
      json[r'category'] = this.category;
    } else {
      json[r'category'] = null;
    }
      json[r'category_slug'] = this.categorySlug;
      json[r'category_title'] = this.categoryTitle;
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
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
    return json;
  }

  /// Returns a new [PatchedCustomizationOptionRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PatchedCustomizationOptionRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return PatchedCustomizationOptionRequest(
        category: mapValueOfType<String>(json, r'category'),
        categorySlug: mapValueOfType<String>(json, r'category_slug') ?? '',
        categoryTitle: mapValueOfType<String>(json, r'category_title') ?? '',
        title: mapValueOfType<String>(json, r'title'),
        description: mapValueOfType<String>(json, r'description'),
        imageUrl: mapValueOfType<String>(json, r'image_url'),
        extraPrice: mapValueOfType<double>(json, r'extra_price'),
        isActive: mapValueOfType<bool>(json, r'is_active'),
        displayOrder: mapValueOfType<int>(json, r'display_order'),
      );
    }
    return null;
  }

  static List<PatchedCustomizationOptionRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PatchedCustomizationOptionRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PatchedCustomizationOptionRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PatchedCustomizationOptionRequest> mapFromJson(dynamic json) {
    final map = <String, PatchedCustomizationOptionRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PatchedCustomizationOptionRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PatchedCustomizationOptionRequest-objects as value to a dart map
  static Map<String, List<PatchedCustomizationOptionRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PatchedCustomizationOptionRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PatchedCustomizationOptionRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

