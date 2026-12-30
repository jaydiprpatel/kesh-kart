//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AuditLog {
  /// Returns a new [AuditLog] instance.
  AuditLog({
    required this.id,
    required this.workspace,
    required this.actor,
    this.actorUsername = 'System',
    required this.user,
    required this.action,
    required this.resourceType,
    required this.resourceId,
    required this.targetRepresentation,
    required this.ipAddress,
    required this.userAgent,
    required this.metadata,
    required this.createdAt,
  });

  int id;

  int workspace;

  String? actor;

  String actorUsername;

  String user;

  String action;

  String resourceType;

  String resourceId;

  String targetRepresentation;

  String ipAddress;

  String userAgent;

  Object? metadata;

  DateTime createdAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AuditLog &&
    other.id == id &&
    other.workspace == workspace &&
    other.actor == actor &&
    other.actorUsername == actorUsername &&
    other.user == user &&
    other.action == action &&
    other.resourceType == resourceType &&
    other.resourceId == resourceId &&
    other.targetRepresentation == targetRepresentation &&
    other.ipAddress == ipAddress &&
    other.userAgent == userAgent &&
    other.metadata == metadata &&
    other.createdAt == createdAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (workspace.hashCode) +
    (actor == null ? 0 : actor!.hashCode) +
    (actorUsername.hashCode) +
    (user.hashCode) +
    (action.hashCode) +
    (resourceType.hashCode) +
    (resourceId.hashCode) +
    (targetRepresentation.hashCode) +
    (ipAddress.hashCode) +
    (userAgent.hashCode) +
    (metadata == null ? 0 : metadata!.hashCode) +
    (createdAt.hashCode);

  @override
  String toString() => 'AuditLog[id=$id, workspace=$workspace, actor=$actor, actorUsername=$actorUsername, user=$user, action=$action, resourceType=$resourceType, resourceId=$resourceId, targetRepresentation=$targetRepresentation, ipAddress=$ipAddress, userAgent=$userAgent, metadata=$metadata, createdAt=$createdAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'workspace'] = this.workspace;
    if (this.actor != null) {
      json[r'actor'] = this.actor;
    } else {
      json[r'actor'] = null;
    }
      json[r'actor_username'] = this.actorUsername;
      json[r'user'] = this.user;
      json[r'action'] = this.action;
      json[r'resource_type'] = this.resourceType;
      json[r'resource_id'] = this.resourceId;
      json[r'target_representation'] = this.targetRepresentation;
      json[r'ip_address'] = this.ipAddress;
      json[r'user_agent'] = this.userAgent;
    if (this.metadata != null) {
      json[r'metadata'] = this.metadata;
    } else {
      json[r'metadata'] = null;
    }
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [AuditLog] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AuditLog? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "AuditLog[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "AuditLog[id]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "AuditLog[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "AuditLog[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'actor'), 'Required key "AuditLog[actor]" is missing from JSON.');
        assert(json.containsKey(r'actor_username'), 'Required key "AuditLog[actor_username]" is missing from JSON.');
        assert(json[r'actor_username'] != null, 'Required key "AuditLog[actor_username]" has a null value in JSON.');
        assert(json.containsKey(r'user'), 'Required key "AuditLog[user]" is missing from JSON.');
        assert(json[r'user'] != null, 'Required key "AuditLog[user]" has a null value in JSON.');
        assert(json.containsKey(r'action'), 'Required key "AuditLog[action]" is missing from JSON.');
        assert(json[r'action'] != null, 'Required key "AuditLog[action]" has a null value in JSON.');
        assert(json.containsKey(r'resource_type'), 'Required key "AuditLog[resource_type]" is missing from JSON.');
        assert(json[r'resource_type'] != null, 'Required key "AuditLog[resource_type]" has a null value in JSON.');
        assert(json.containsKey(r'resource_id'), 'Required key "AuditLog[resource_id]" is missing from JSON.');
        assert(json[r'resource_id'] != null, 'Required key "AuditLog[resource_id]" has a null value in JSON.');
        assert(json.containsKey(r'target_representation'), 'Required key "AuditLog[target_representation]" is missing from JSON.');
        assert(json[r'target_representation'] != null, 'Required key "AuditLog[target_representation]" has a null value in JSON.');
        assert(json.containsKey(r'ip_address'), 'Required key "AuditLog[ip_address]" is missing from JSON.');
        assert(json[r'ip_address'] != null, 'Required key "AuditLog[ip_address]" has a null value in JSON.');
        assert(json.containsKey(r'user_agent'), 'Required key "AuditLog[user_agent]" is missing from JSON.');
        assert(json[r'user_agent'] != null, 'Required key "AuditLog[user_agent]" has a null value in JSON.');
        assert(json.containsKey(r'metadata'), 'Required key "AuditLog[metadata]" is missing from JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "AuditLog[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "AuditLog[created_at]" has a null value in JSON.');
        return true;
      }());

      return AuditLog(
        id: mapValueOfType<int>(json, r'id')!,
        workspace: mapValueOfType<int>(json, r'workspace')!,
        actor: mapValueOfType<String>(json, r'actor'),
        actorUsername: mapValueOfType<String>(json, r'actor_username')!,
        user: mapValueOfType<String>(json, r'user')!,
        action: mapValueOfType<String>(json, r'action')!,
        resourceType: mapValueOfType<String>(json, r'resource_type')!,
        resourceId: mapValueOfType<String>(json, r'resource_id')!,
        targetRepresentation: mapValueOfType<String>(json, r'target_representation')!,
        ipAddress: mapValueOfType<String>(json, r'ip_address')!,
        userAgent: mapValueOfType<String>(json, r'user_agent')!,
        metadata: mapValueOfType<Object>(json, r'metadata'),
        createdAt: mapDateTime(json, r'created_at', r'')!,
      );
    }
    return null;
  }

  static List<AuditLog> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AuditLog>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AuditLog.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AuditLog> mapFromJson(dynamic json) {
    final map = <String, AuditLog>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AuditLog.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AuditLog-objects as value to a dart map
  static Map<String, List<AuditLog>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AuditLog>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AuditLog.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'workspace',
    'actor',
    'actor_username',
    'user',
    'action',
    'resource_type',
    'resource_id',
    'target_representation',
    'ip_address',
    'user_agent',
    'metadata',
    'created_at',
  };
}

