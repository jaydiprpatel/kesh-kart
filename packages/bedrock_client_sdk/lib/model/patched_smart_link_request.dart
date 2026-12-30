//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PatchedSmartLinkRequest {
  /// Returns a new [PatchedSmartLinkRequest] instance.
  PatchedSmartLinkRequest({
    this.slug,
    this.customSlug,
    this.title,
    this.destinationUrl,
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

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? destinationUrl;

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
  bool operator ==(Object other) => identical(this, other) || other is PatchedSmartLinkRequest &&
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
    (destinationUrl == null ? 0 : destinationUrl!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (metadata == null ? 0 : metadata!.hashCode);

  @override
  String toString() => 'PatchedSmartLinkRequest[slug=$slug, customSlug=$customSlug, title=$title, destinationUrl=$destinationUrl, status=$status, expiresAt=$expiresAt, metadata=$metadata]';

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
    if (this.destinationUrl != null) {
      json[r'destination_url'] = this.destinationUrl;
    } else {
      json[r'destination_url'] = null;
    }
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

  /// Returns a new [PatchedSmartLinkRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PatchedSmartLinkRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return PatchedSmartLinkRequest(
        slug: mapValueOfType<String>(json, r'slug'),
        customSlug: mapValueOfType<String>(json, r'custom_slug'),
        title: mapValueOfType<String>(json, r'title'),
        destinationUrl: mapValueOfType<String>(json, r'destination_url'),
        status: SmartLinkStatusEnum.fromJson(json[r'status']),
        expiresAt: mapDateTime(json, r'expires_at', r''),
        metadata: mapValueOfType<Object>(json, r'metadata'),
      );
    }
    return null;
  }

  static List<PatchedSmartLinkRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PatchedSmartLinkRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PatchedSmartLinkRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PatchedSmartLinkRequest> mapFromJson(dynamic json) {
    final map = <String, PatchedSmartLinkRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PatchedSmartLinkRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PatchedSmartLinkRequest-objects as value to a dart map
  static Map<String, List<PatchedSmartLinkRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PatchedSmartLinkRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PatchedSmartLinkRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

