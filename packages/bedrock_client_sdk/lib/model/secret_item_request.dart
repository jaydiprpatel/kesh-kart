//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SecretItemRequest {
  /// Returns a new [SecretItemRequest] instance.
  SecretItemRequest({
    required this.workspace,
    required this.name,
    this.value,
    this.expirationAt,
    this.rotationDays,
  });

  int workspace;

  String name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? value;

  DateTime? expirationAt;

  /// Minimum value: -9223372036854775808
  /// Maximum value: 9223372036854775807
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? rotationDays;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SecretItemRequest &&
    other.workspace == workspace &&
    other.name == name &&
    other.value == value &&
    other.expirationAt == expirationAt &&
    other.rotationDays == rotationDays;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (workspace.hashCode) +
    (name.hashCode) +
    (value == null ? 0 : value!.hashCode) +
    (expirationAt == null ? 0 : expirationAt!.hashCode) +
    (rotationDays == null ? 0 : rotationDays!.hashCode);

  @override
  String toString() => 'SecretItemRequest[workspace=$workspace, name=$name, value=$value, expirationAt=$expirationAt, rotationDays=$rotationDays]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'workspace'] = this.workspace;
      json[r'name'] = this.name;
    if (this.value != null) {
      json[r'value'] = this.value;
    } else {
      json[r'value'] = null;
    }
    if (this.expirationAt != null) {
      json[r'expiration_at'] = this.expirationAt!.toUtc().toIso8601String();
    } else {
      json[r'expiration_at'] = null;
    }
    if (this.rotationDays != null) {
      json[r'rotation_days'] = this.rotationDays;
    } else {
      json[r'rotation_days'] = null;
    }
    return json;
  }

  /// Returns a new [SecretItemRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SecretItemRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'workspace'), 'Required key "SecretItemRequest[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "SecretItemRequest[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "SecretItemRequest[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "SecretItemRequest[name]" has a null value in JSON.');
        return true;
      }());

      return SecretItemRequest(
        workspace: mapValueOfType<int>(json, r'workspace')!,
        name: mapValueOfType<String>(json, r'name')!,
        value: mapValueOfType<String>(json, r'value'),
        expirationAt: mapDateTime(json, r'expiration_at', r''),
        rotationDays: mapValueOfType<int>(json, r'rotation_days'),
      );
    }
    return null;
  }

  static List<SecretItemRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SecretItemRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SecretItemRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SecretItemRequest> mapFromJson(dynamic json) {
    final map = <String, SecretItemRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SecretItemRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SecretItemRequest-objects as value to a dart map
  static Map<String, List<SecretItemRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SecretItemRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SecretItemRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'workspace',
    'name',
  };
}

