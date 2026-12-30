//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Announcement {
  /// Returns a new [Announcement] instance.
  Announcement({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.title,
    required this.content,
    this.announcementType,
    this.publishedAt,
  });

  int id;

  DateTime createdAt;

  DateTime updatedAt;

  String title;

  String content;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  AnnouncementTypeEnum? announcementType;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  DateTime? publishedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Announcement &&
    other.id == id &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.title == title &&
    other.content == content &&
    other.announcementType == announcementType &&
    other.publishedAt == publishedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (title.hashCode) +
    (content.hashCode) +
    (announcementType == null ? 0 : announcementType!.hashCode) +
    (publishedAt == null ? 0 : publishedAt!.hashCode);

  @override
  String toString() => 'Announcement[id=$id, createdAt=$createdAt, updatedAt=$updatedAt, title=$title, content=$content, announcementType=$announcementType, publishedAt=$publishedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
      json[r'title'] = this.title;
      json[r'content'] = this.content;
    if (this.announcementType != null) {
      json[r'announcement_type'] = this.announcementType;
    } else {
      json[r'announcement_type'] = null;
    }
    if (this.publishedAt != null) {
      json[r'published_at'] = this.publishedAt!.toUtc().toIso8601String();
    } else {
      json[r'published_at'] = null;
    }
    return json;
  }

  /// Returns a new [Announcement] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Announcement? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "Announcement[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "Announcement[id]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "Announcement[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "Announcement[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "Announcement[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "Announcement[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "Announcement[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "Announcement[title]" has a null value in JSON.');
        assert(json.containsKey(r'content'), 'Required key "Announcement[content]" is missing from JSON.');
        assert(json[r'content'] != null, 'Required key "Announcement[content]" has a null value in JSON.');
        return true;
      }());

      return Announcement(
        id: mapValueOfType<int>(json, r'id')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
        title: mapValueOfType<String>(json, r'title')!,
        content: mapValueOfType<String>(json, r'content')!,
        announcementType: AnnouncementTypeEnum.fromJson(json[r'announcement_type']),
        publishedAt: mapDateTime(json, r'published_at', r''),
      );
    }
    return null;
  }

  static List<Announcement> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Announcement>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Announcement.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Announcement> mapFromJson(dynamic json) {
    final map = <String, Announcement>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Announcement.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Announcement-objects as value to a dart map
  static Map<String, List<Announcement>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Announcement>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Announcement.listFromJson(entry.value, growable: growable,);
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
    'content',
  };
}

