//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class IntegrationAppRequest {
  /// Returns a new [IntegrationAppRequest] instance.
  IntegrationAppRequest({
    required this.name,
    required this.description,
    required this.category,
    this.official,
    this.oauthUrl,
    this.status,
  });

  String name;

  String description;

  String category;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? official;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  IntegrationAppOauthUrl? oauthUrl;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  @override
  bool operator ==(Object other) => identical(this, other) || other is IntegrationAppRequest &&
    other.name == name &&
    other.description == description &&
    other.category == category &&
    other.official == official &&
    other.oauthUrl == oauthUrl &&
    other.status == status;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (name.hashCode) +
    (description.hashCode) +
    (category.hashCode) +
    (official == null ? 0 : official!.hashCode) +
    (oauthUrl == null ? 0 : oauthUrl!.hashCode) +
    (status == null ? 0 : status!.hashCode);

  @override
  String toString() => 'IntegrationAppRequest[name=$name, description=$description, category=$category, official=$official, oauthUrl=$oauthUrl, status=$status]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'name'] = this.name;
      json[r'description'] = this.description;
      json[r'category'] = this.category;
    if (this.official != null) {
      json[r'official'] = this.official;
    } else {
      json[r'official'] = null;
    }
    if (this.oauthUrl != null) {
      json[r'oauth_url'] = this.oauthUrl;
    } else {
      json[r'oauth_url'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    return json;
  }

  /// Returns a new [IntegrationAppRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static IntegrationAppRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'name'), 'Required key "IntegrationAppRequest[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "IntegrationAppRequest[name]" has a null value in JSON.');
        assert(json.containsKey(r'description'), 'Required key "IntegrationAppRequest[description]" is missing from JSON.');
        assert(json[r'description'] != null, 'Required key "IntegrationAppRequest[description]" has a null value in JSON.');
        assert(json.containsKey(r'category'), 'Required key "IntegrationAppRequest[category]" is missing from JSON.');
        assert(json[r'category'] != null, 'Required key "IntegrationAppRequest[category]" has a null value in JSON.');
        return true;
      }());

      return IntegrationAppRequest(
        name: mapValueOfType<String>(json, r'name')!,
        description: mapValueOfType<String>(json, r'description')!,
        category: mapValueOfType<String>(json, r'category')!,
        official: mapValueOfType<bool>(json, r'official'),
        oauthUrl: IntegrationAppOauthUrl.fromJson(json[r'oauth_url']),
        status: mapValueOfType<String>(json, r'status'),
      );
    }
    return null;
  }

  static List<IntegrationAppRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <IntegrationAppRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = IntegrationAppRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, IntegrationAppRequest> mapFromJson(dynamic json) {
    final map = <String, IntegrationAppRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = IntegrationAppRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of IntegrationAppRequest-objects as value to a dart map
  static Map<String, List<IntegrationAppRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<IntegrationAppRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = IntegrationAppRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
    'description',
    'category',
  };
}

