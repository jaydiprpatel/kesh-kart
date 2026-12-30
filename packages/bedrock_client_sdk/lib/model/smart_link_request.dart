//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SmartLinkRequest {
  /// Returns a new [SmartLinkRequest] instance.
  SmartLinkRequest({
    this.slug,
    this.customSlug,
    this.title,
    required this.destinationUrl,
    this.status,
    this.expiresAt,
    this.metadata,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? slug;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? customSlug;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? title;

  String destinationUrl;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SmartLinkStatusEnum? status;

  DateTime? expiresAt;

  Object? metadata;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SmartLinkRequest &&
    other.slug == slug &&
    other.customSlug == customSlug &&
    other.title == title &&
    other.destinationUrl == destinationUrl &&
    other.status == status &&
    other.expiresAt == expiresAt &&
    other.metadata == metadata;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (slug == null ? 0 : slug!.hashCode) +
    (customSlug == null ? 0 : customSlug!.hashCode) +
    (title == null ? 0 : title!.hashCode) +
    (destinationUrl.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (metadata == null ? 0 : metadata!.hashCode);

  @override
  String toString() => 'SmartLinkRequest[slug=$slug, customSlug=$customSlug, title=$title, destinationUrl=$destinationUrl, status=$status, expiresAt=$expiresAt, metadata=$metadata]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.slug != null) {
      json[r'slug'] = this.slug;
    } else {
      json[r'slug'] = null;
    }
    if (this.customSlug != null) {
      json[r'custom_slug'] = this.customSlug;
    } else {
      json[r'custom_slug'] = null;
    }
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
      json[r'destination_url'] = this.destinationUrl;
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.expiresAt != null) {
      json[r'expires_at'] = this.expiresAt!.toUtc().toIso8601String();
    } else {
      json[r'expires_at'] = null;
    }
    if (this.metadata != null) {
      json[r'metadata'] = this.metadata;
    } else {
      json[r'metadata'] = null;
    }
    return json;
  }

  /// Returns a new [SmartLinkRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SmartLinkRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'destination_url'), 'Required key "SmartLinkRequest[destination_url]" is missing from JSON.');
        assert(json[r'destination_url'] != null, 'Required key "SmartLinkRequest[destination_url]" has a null value in JSON.');
        return true;
      }());

      return SmartLinkRequest(
        slug: mapValueOfType<String>(json, r'slug'),
        customSlug: mapValueOfType<String>(json, r'custom_slug'),
        title: mapValueOfType<String>(json, r'title'),
        destinationUrl: mapValueOfType<String>(json, r'destination_url')!,
        status: SmartLinkStatusEnum.fromJson(json[r'status']),
        expiresAt: mapDateTime(json, r'expires_at', r''),
        metadata: mapValueOfType<Object>(json, r'metadata'),
      );
    }
    return null;
  }

  static List<SmartLinkRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SmartLinkRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SmartLinkRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SmartLinkRequest> mapFromJson(dynamic json) {
    final map = <String, SmartLinkRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SmartLinkRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SmartLinkRequest-objects as value to a dart map
  static Map<String, List<SmartLinkRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SmartLinkRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SmartLinkRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'destination_url',
  };
}

