//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class LeenksWorkspaceRequest {
  /// Returns a new [LeenksWorkspaceRequest] instance.
  LeenksWorkspaceRequest({
    required this.name,
    this.logo,
    this.description,
    this.timezone,
    this.country,
  });

  String name;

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
  bool operator ==(Object other) => identical(this, other) || other is LeenksWorkspaceRequest &&
    other.name == name &&
    other.logo == logo &&
    other.description == description &&
    other.timezone == timezone &&
    other.country == country;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (name.hashCode) +
    (logo == null ? 0 : logo!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (timezone == null ? 0 : timezone!.hashCode) +
    (country == null ? 0 : country!.hashCode);

  @override
  String toString() => 'LeenksWorkspaceRequest[name=$name, logo=$logo, description=$description, timezone=$timezone, country=$country]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'name'] = this.name;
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

  /// Returns a new [LeenksWorkspaceRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static LeenksWorkspaceRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'name'), 'Required key "LeenksWorkspaceRequest[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "LeenksWorkspaceRequest[name]" has a null value in JSON.');
        return true;
      }());

      return LeenksWorkspaceRequest(
        name: mapValueOfType<String>(json, r'name')!,
        logo: null, // No support for decoding binary content from JSON
        description: mapValueOfType<String>(json, r'description'),
        timezone: mapValueOfType<String>(json, r'timezone'),
        country: mapValueOfType<String>(json, r'country'),
      );
    }
    return null;
  }

  static List<LeenksWorkspaceRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <LeenksWorkspaceRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = LeenksWorkspaceRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, LeenksWorkspaceRequest> mapFromJson(dynamic json) {
    final map = <String, LeenksWorkspaceRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = LeenksWorkspaceRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of LeenksWorkspaceRequest-objects as value to a dart map
  static Map<String, List<LeenksWorkspaceRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<LeenksWorkspaceRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = LeenksWorkspaceRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
  };
}

