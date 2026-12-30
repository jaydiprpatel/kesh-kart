//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WorkspaceInvitation {
  /// Returns a new [WorkspaceInvitation] instance.
  WorkspaceInvitation({
    required this.id,
    required this.workspace,
    required this.email,
    this.role,
    required this.token,
    required this.invitedBy,
    required this.invitedByUsername,
    required this.status,
    required this.expiresAt,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;

  int workspace;

  String email;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RoleEnum? role;

  String token;

  String? invitedBy;

  String invitedByUsername;

  Status3aeEnum status;

  DateTime expiresAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WorkspaceInvitation &&
    other.id == id &&
    other.workspace == workspace &&
    other.email == email &&
    other.role == role &&
    other.token == token &&
    other.invitedBy == invitedBy &&
    other.invitedByUsername == invitedByUsername &&
    other.status == status &&
    other.expiresAt == expiresAt &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (workspace.hashCode) +
    (email.hashCode) +
    (role == null ? 0 : role!.hashCode) +
    (token.hashCode) +
    (invitedBy == null ? 0 : invitedBy!.hashCode) +
    (invitedByUsername.hashCode) +
    (status.hashCode) +
    (expiresAt.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'WorkspaceInvitation[id=$id, workspace=$workspace, email=$email, role=$role, token=$token, invitedBy=$invitedBy, invitedByUsername=$invitedByUsername, status=$status, expiresAt=$expiresAt, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'workspace'] = this.workspace;
      json[r'email'] = this.email;
    if (this.role != null) {
      json[r'role'] = this.role;
    } else {
      json[r'role'] = null;
    }
      json[r'token'] = this.token;
    if (this.invitedBy != null) {
      json[r'invited_by'] = this.invitedBy;
    } else {
      json[r'invited_by'] = null;
    }
      json[r'invited_by_username'] = this.invitedByUsername;
      json[r'status'] = this.status;
      json[r'expires_at'] = this.expiresAt.toUtc().toIso8601String();
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [WorkspaceInvitation] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkspaceInvitation? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "WorkspaceInvitation[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "WorkspaceInvitation[id]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "WorkspaceInvitation[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "WorkspaceInvitation[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'email'), 'Required key "WorkspaceInvitation[email]" is missing from JSON.');
        assert(json[r'email'] != null, 'Required key "WorkspaceInvitation[email]" has a null value in JSON.');
        assert(json.containsKey(r'token'), 'Required key "WorkspaceInvitation[token]" is missing from JSON.');
        assert(json[r'token'] != null, 'Required key "WorkspaceInvitation[token]" has a null value in JSON.');
        assert(json.containsKey(r'invited_by'), 'Required key "WorkspaceInvitation[invited_by]" is missing from JSON.');
        assert(json.containsKey(r'invited_by_username'), 'Required key "WorkspaceInvitation[invited_by_username]" is missing from JSON.');
        assert(json[r'invited_by_username'] != null, 'Required key "WorkspaceInvitation[invited_by_username]" has a null value in JSON.');
        assert(json.containsKey(r'status'), 'Required key "WorkspaceInvitation[status]" is missing from JSON.');
        assert(json[r'status'] != null, 'Required key "WorkspaceInvitation[status]" has a null value in JSON.');
        assert(json.containsKey(r'expires_at'), 'Required key "WorkspaceInvitation[expires_at]" is missing from JSON.');
        assert(json[r'expires_at'] != null, 'Required key "WorkspaceInvitation[expires_at]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "WorkspaceInvitation[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "WorkspaceInvitation[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "WorkspaceInvitation[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "WorkspaceInvitation[updated_at]" has a null value in JSON.');
        return true;
      }());

      return WorkspaceInvitation(
        id: mapValueOfType<int>(json, r'id')!,
        workspace: mapValueOfType<int>(json, r'workspace')!,
        email: mapValueOfType<String>(json, r'email')!,
        role: RoleEnum.fromJson(json[r'role']),
        token: mapValueOfType<String>(json, r'token')!,
        invitedBy: mapValueOfType<String>(json, r'invited_by'),
        invitedByUsername: mapValueOfType<String>(json, r'invited_by_username')!,
        status: Status3aeEnum.fromJson(json[r'status'])!,
        expiresAt: mapDateTime(json, r'expires_at', r'')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
      );
    }
    return null;
  }

  static List<WorkspaceInvitation> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WorkspaceInvitation>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkspaceInvitation.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkspaceInvitation> mapFromJson(dynamic json) {
    final map = <String, WorkspaceInvitation>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkspaceInvitation.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkspaceInvitation-objects as value to a dart map
  static Map<String, List<WorkspaceInvitation>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WorkspaceInvitation>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkspaceInvitation.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'workspace',
    'email',
    'token',
    'invited_by',
    'invited_by_username',
    'status',
    'expires_at',
    'created_at',
    'updated_at',
  };
}

