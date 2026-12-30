//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PatchedAPIKeyRequest {
  /// Returns a new [PatchedAPIKeyRequest] instance.
  PatchedAPIKeyRequest({
    this.workspace,
    this.name,
    this.description,
    this.permissions,
    this.environment,
    this.status,
    this.rateLimit,
    this.expiresAt,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? workspace;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  Object? permissions;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  APIKeyEnvironmentEnum? environment;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  APIKeyStatusEnum? status;

  /// Minimum value: -9223372036854775808
  /// Maximum value: 9223372036854775807
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? rateLimit;

  DateTime? expiresAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is PatchedAPIKeyRequest &&
    other.workspace == workspace &&
    other.name == name &&
    other.description == description &&
    other.permissions == permissions &&
    other.environment == environment &&
    other.status == status &&
    other.rateLimit == rateLimit &&
    other.expiresAt == expiresAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (workspace == null ? 0 : workspace!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (permissions == null ? 0 : permissions!.hashCode) +
    (environment == null ? 0 : environment!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (rateLimit == null ? 0 : rateLimit!.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode);

  @override
  String toString() => 'PatchedAPIKeyRequest[workspace=$workspace, name=$name, description=$description, permissions=$permissions, environment=$environment, status=$status, rateLimit=$rateLimit, expiresAt=$expiresAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.workspace != null) {
      json[r'workspace'] = this.workspace;
    } else {
      json[r'workspace'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.permissions != null) {
      json[r'permissions'] = this.permissions;
    } else {
      json[r'permissions'] = null;
    }
    if (this.environment != null) {
      json[r'environment'] = this.environment;
    } else {
      json[r'environment'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.rateLimit != null) {
      json[r'rate_limit'] = this.rateLimit;
    } else {
      json[r'rate_limit'] = null;
    }
    if (this.expiresAt != null) {
      json[r'expires_at'] = this.expiresAt!.toUtc().toIso8601String();
    } else {
      json[r'expires_at'] = null;
    }
    return json;
  }

  /// Returns a new [PatchedAPIKeyRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PatchedAPIKeyRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return PatchedAPIKeyRequest(
        workspace: mapValueOfType<int>(json, r'workspace'),
        name: mapValueOfType<String>(json, r'name'),
        description: mapValueOfType<String>(json, r'description'),
        permissions: mapValueOfType<Object>(json, r'permissions'),
        environment: APIKeyEnvironmentEnum.fromJson(json[r'environment']),
        status: APIKeyStatusEnum.fromJson(json[r'status']),
        rateLimit: mapValueOfType<int>(json, r'rate_limit'),
        expiresAt: mapDateTime(json, r'expires_at', r''),
      );
    }
    return null;
  }

  static List<PatchedAPIKeyRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PatchedAPIKeyRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PatchedAPIKeyRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PatchedAPIKeyRequest> mapFromJson(dynamic json) {
    final map = <String, PatchedAPIKeyRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PatchedAPIKeyRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PatchedAPIKeyRequest-objects as value to a dart map
  static Map<String, List<PatchedAPIKeyRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PatchedAPIKeyRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PatchedAPIKeyRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

