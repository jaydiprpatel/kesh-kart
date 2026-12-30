//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PatchedLeenksWorkspaceRequest {
  /// Returns a new [PatchedLeenksWorkspaceRequest] instance.
  PatchedLeenksWorkspaceRequest({
    this.name,
    this.logo,
    this.description,
    this.timezone,
    this.country,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  MultipartFile? logo;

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
  String? timezone;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? country;

  @override
  bool operator ==(Object other) => identical(this, other) || other is PatchedLeenksWorkspaceRequest &&
    other.name == name &&
    other.logo == logo &&
    other.description == description &&
    other.timezone == timezone &&
    other.country == country;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (name == null ? 0 : name!.hashCode) +
    (logo == null ? 0 : logo!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (timezone == null ? 0 : timezone!.hashCode) +
    (country == null ? 0 : country!.hashCode);

  @override
  String toString() => 'PatchedLeenksWorkspaceRequest[name=$name, logo=$logo, description=$description, timezone=$timezone, country=$country]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.logo != null) {
      json[r'logo'] = this.logo;
    } else {
      json[r'logo'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.timezone != null) {
      json[r'timezone'] = this.timezone;
    } else {
      json[r'timezone'] = null;
    }
    if (this.country != null) {
      json[r'country'] = this.country;
    } else {
      json[r'country'] = null;
    }
    return json;
  }

  /// Returns a new [PatchedLeenksWorkspaceRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PatchedLeenksWorkspaceRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return PatchedLeenksWorkspaceRequest(
        name: mapValueOfType<String>(json, r'name'),
        logo: null, // No support for decoding binary content from JSON
        description: mapValueOfType<String>(json, r'description'),
        timezone: mapValueOfType<String>(json, r'timezone'),
        country: mapValueOfType<String>(json, r'country'),
      );
    }
    return null;
  }

  static List<PatchedLeenksWorkspaceRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PatchedLeenksWorkspaceRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PatchedLeenksWorkspaceRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PatchedLeenksWorkspaceRequest> mapFromJson(dynamic json) {
    final map = <String, PatchedLeenksWorkspaceRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PatchedLeenksWorkspaceRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PatchedLeenksWorkspaceRequest-objects as value to a dart map
  static Map<String, List<PatchedLeenksWorkspaceRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PatchedLeenksWorkspaceRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PatchedLeenksWorkspaceRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

