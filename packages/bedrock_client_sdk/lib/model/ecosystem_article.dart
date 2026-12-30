//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EcosystemArticle {
  /// Returns a new [EcosystemArticle] instance.
  EcosystemArticle({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.title,
    required this.slug,
    this.category,
    required this.content,
    this.isPublished,
  });

  int id;

  DateTime createdAt;

  DateTime updatedAt;

  String title;

  String slug;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EcosystemArticleCategoryEnum? category;

  String content;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isPublished;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EcosystemArticle &&
    other.id == id &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.title == title &&
    other.slug == slug &&
    other.category == category &&
    other.content == content &&
    other.isPublished == isPublished;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (title.hashCode) +
    (slug.hashCode) +
    (category == null ? 0 : category!.hashCode) +
    (content.hashCode) +
    (isPublished == null ? 0 : isPublished!.hashCode);

  @override
  String toString() => 'EcosystemArticle[id=$id, createdAt=$createdAt, updatedAt=$updatedAt, title=$title, slug=$slug, category=$category, content=$content, isPublished=$isPublished]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
      json[r'title'] = this.title;
      json[r'slug'] = this.slug;
    if (this.category != null) {
      json[r'category'] = this.category;
    } else {
      json[r'category'] = null;
    }
      json[r'content'] = this.content;
    if (this.isPublished != null) {
      json[r'is_published'] = this.isPublished;
    } else {
      json[r'is_published'] = null;
    }
    return json;
  }

  /// Returns a new [EcosystemArticle] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EcosystemArticle? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "EcosystemArticle[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "EcosystemArticle[id]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "EcosystemArticle[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "EcosystemArticle[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "EcosystemArticle[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "EcosystemArticle[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "EcosystemArticle[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "EcosystemArticle[title]" has a null value in JSON.');
        assert(json.containsKey(r'slug'), 'Required key "EcosystemArticle[slug]" is missing from JSON.');
        assert(json[r'slug'] != null, 'Required key "EcosystemArticle[slug]" has a null value in JSON.');
        assert(json.containsKey(r'content'), 'Required key "EcosystemArticle[content]" is missing from JSON.');
        assert(json[r'content'] != null, 'Required key "EcosystemArticle[content]" has a null value in JSON.');
        return true;
      }());

      return EcosystemArticle(
        id: mapValueOfType<int>(json, r'id')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
        title: mapValueOfType<String>(json, r'title')!,
        slug: mapValueOfType<String>(json, r'slug')!,
        category: EcosystemArticleCategoryEnum.fromJson(json[r'category']),
        content: mapValueOfType<String>(json, r'content')!,
        isPublished: mapValueOfType<bool>(json, r'is_published'),
      );
    }
    return null;
  }

  static List<EcosystemArticle> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EcosystemArticle>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EcosystemArticle.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EcosystemArticle> mapFromJson(dynamic json) {
    final map = <String, EcosystemArticle>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EcosystemArticle.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EcosystemArticle-objects as value to a dart map
  static Map<String, List<EcosystemArticle>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EcosystemArticle>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EcosystemArticle.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'created_at',
    'updated_at',
    'title',
    'slug',
    'content',
  };
}

