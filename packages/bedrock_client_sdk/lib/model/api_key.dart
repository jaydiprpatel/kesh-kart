//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class APIKey {
  /// Returns a new [APIKey] instance.
  APIKey({
    required this.id,
    required this.workspace,
    required this.name,
    this.description,
    required this.keyPrefix,
    this.permissions,
    this.environment,
    this.status,
    this.rateLimit,
    this.expiresAt,
    required this.lastUsedAt,
    required this.createdBy,
    required this.createdByEmail,
    required this.createdAt,
    required this.updatedAt,
    required this.secretKey,
    this.totalRequests = 0,
  });

  int id;

  int workspace;

  String name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  String keyPrefix;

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

  DateTime? lastUsedAt;

  String? createdBy;

  String createdByEmail;

  DateTime createdAt;

  DateTime updatedAt;

  String secretKey;

  int totalRequests;

  @override
  bool operator ==(Object other) => identical(this, other) || other is APIKey &&
    other.id == id &&
    other.workspace == workspace &&
    other.name == name &&
    other.description == description &&
    other.keyPrefix == keyPrefix &&
    other.permissions == permissions &&
    other.environment == environment &&
    other.status == status &&
    other.rateLimit == rateLimit &&
    other.expiresAt == expiresAt &&
    other.lastUsedAt == lastUsedAt &&
    other.createdBy == createdBy &&
    other.createdByEmail == createdByEmail &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.secretKey == secretKey &&
    other.totalRequests == totalRequests;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (workspace.hashCode) +
    (name.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (keyPrefix.hashCode) +
    (permissions == null ? 0 : permissions!.hashCode) +
    (environment == null ? 0 : environment!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (rateLimit == null ? 0 : rateLimit!.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (lastUsedAt == null ? 0 : lastUsedAt!.hashCode) +
    (createdBy == null ? 0 : createdBy!.hashCode) +
    (createdByEmail.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (secretKey.hashCode) +
    (totalRequests.hashCode);

  @override
  String toString() => 'APIKey[id=$id, workspace=$workspace, name=$name, description=$description, keyPrefix=$keyPrefix, permissions=$permissions, environment=$environment, status=$status, rateLimit=$rateLimit, expiresAt=$expiresAt, lastUsedAt=$lastUsedAt, createdBy=$createdBy, createdByEmail=$createdByEmail, createdAt=$createdAt, updatedAt=$updatedAt, secretKey=$secretKey, totalRequests=$totalRequests]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'workspace'] = this.workspace;
      json[r'name'] = this.name;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
      json[r'key_prefix'] = this.keyPrefix;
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
    if (this.lastUsedAt != null) {
      json[r'last_used_at'] = this.lastUsedAt!.toUtc().toIso8601String();
    } else {
      json[r'last_used_at'] = null;
    }
    if (this.createdBy != null) {
      json[r'created_by'] = this.createdBy;
    } else {
      json[r'created_by'] = null;
    }
      json[r'created_by_email'] = this.createdByEmail;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
      json[r'secret_key'] = this.secretKey;
      json[r'total_requests'] = this.totalRequests;
    return json;
  }

  /// Returns a new [APIKey] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static APIKey? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "APIKey[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "APIKey[id]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "APIKey[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "APIKey[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "APIKey[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "APIKey[name]" has a null value in JSON.');
        assert(json.containsKey(r'key_prefix'), 'Required key "APIKey[key_prefix]" is missing from JSON.');
        assert(json[r'key_prefix'] != null, 'Required key "APIKey[key_prefix]" has a null value in JSON.');
        assert(json.containsKey(r'last_used_at'), 'Required key "APIKey[last_used_at]" is missing from JSON.');
        assert(json.containsKey(r'created_by'), 'Required key "APIKey[created_by]" is missing from JSON.');
        assert(json.containsKey(r'created_by_email'), 'Required key "APIKey[created_by_email]" is missing from JSON.');
        assert(json[r'created_by_email'] != null, 'Required key "APIKey[created_by_email]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "APIKey[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "APIKey[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "APIKey[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "APIKey[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'secret_key'), 'Required key "APIKey[secret_key]" is missing from JSON.');
        assert(json[r'secret_key'] != null, 'Required key "APIKey[secret_key]" has a null value in JSON.');
        assert(json.containsKey(r'total_requests'), 'Required key "APIKey[total_requests]" is missing from JSON.');
        assert(json[r'total_requests'] != null, 'Required key "APIKey[total_requests]" has a null value in JSON.');
        return true;
      }());

      return APIKey(
        id: mapValueOfType<int>(json, r'id')!,
        workspace: mapValueOfType<int>(json, r'workspace')!,
        name: mapValueOfType<String>(json, r'name')!,
        description: mapValueOfType<String>(json, r'description'),
        keyPrefix: mapValueOfType<String>(json, r'key_prefix')!,
        permissions: mapValueOfType<Object>(json, r'permissions'),
        environment: APIKeyEnvironmentEnum.fromJson(json[r'environment']),
        status: APIKeyStatusEnum.fromJson(json[r'status']),
        rateLimit: mapValueOfType<int>(json, r'rate_limit'),
        expiresAt: mapDateTime(json, r'expires_at', r''),
        lastUsedAt: mapDateTime(json, r'last_used_at', r''),
        createdBy: mapValueOfType<String>(json, r'created_by'),
        createdByEmail: mapValueOfType<String>(json, r'created_by_email')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
        secretKey: mapValueOfType<String>(json, r'secret_key')!,
        totalRequests: mapValueOfType<int>(json, r'total_requests')!,
      );
    }
    return null;
  }

  static List<APIKey> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <APIKey>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = APIKey.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, APIKey> mapFromJson(dynamic json) {
    final map = <String, APIKey>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = APIKey.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of APIKey-objects as value to a dart map
  static Map<String, List<APIKey>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<APIKey>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = APIKey.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'workspace',
    'name',
    'key_prefix',
    'last_used_at',
    'created_by',
    'created_by_email',
    'created_at',
    'updated_at',
    'secret_key',
    'total_requests',
  };
}

