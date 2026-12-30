//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WorkspaceMember {
  /// Returns a new [WorkspaceMember] instance.
  WorkspaceMember({
    required this.id,
    required this.workspace,
    required this.user,
    required this.username,
    required this.userEmail,
    this.role,
    required this.invitedBy,
    required this.invitedByUsername,
    required this.invitedEmail,
    required this.invitationStatus,
    required this.joinedAt,
    required this.lastActiveAt,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;

  int workspace;

  String? user;

  String username;

  String userEmail;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RoleEnum? role;

  String? invitedBy;

  String invitedByUsername;

  String invitedEmail;

  InvitationStatusEnum invitationStatus;

  DateTime? joinedAt;

  DateTime? lastActiveAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WorkspaceMember &&
    other.id == id &&
    other.workspace == workspace &&
    other.user == user &&
    other.username == username &&
    other.userEmail == userEmail &&
    other.role == role &&
    other.invitedBy == invitedBy &&
    other.invitedByUsername == invitedByUsername &&
    other.invitedEmail == invitedEmail &&
    other.invitationStatus == invitationStatus &&
    other.joinedAt == joinedAt &&
    other.lastActiveAt == lastActiveAt &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (workspace.hashCode) +
    (user == null ? 0 : user!.hashCode) +
    (username.hashCode) +
    (userEmail.hashCode) +
    (role == null ? 0 : role!.hashCode) +
    (invitedBy == null ? 0 : invitedBy!.hashCode) +
    (invitedByUsername.hashCode) +
    (invitedEmail.hashCode) +
    (invitationStatus.hashCode) +
    (joinedAt == null ? 0 : joinedAt!.hashCode) +
    (lastActiveAt == null ? 0 : lastActiveAt!.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'WorkspaceMember[id=$id, workspace=$workspace, user=$user, username=$username, userEmail=$userEmail, role=$role, invitedBy=$invitedBy, invitedByUsername=$invitedByUsername, invitedEmail=$invitedEmail, invitationStatus=$invitationStatus, joinedAt=$joinedAt, lastActiveAt=$lastActiveAt, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'workspace'] = this.workspace;
    if (this.user != null) {
      json[r'user'] = this.user;
    } else {
      json[r'user'] = null;
    }
      json[r'username'] = this.username;
      json[r'user_email'] = this.userEmail;
    if (this.role != null) {
      json[r'role'] = this.role;
    } else {
      json[r'role'] = null;
    }
    if (this.invitedBy != null) {
      json[r'invited_by'] = this.invitedBy;
    } else {
      json[r'invited_by'] = null;
    }
      json[r'invited_by_username'] = this.invitedByUsername;
      json[r'invited_email'] = this.invitedEmail;
      json[r'invitation_status'] = this.invitationStatus;
    if (this.joinedAt != null) {
      json[r'joined_at'] = this.joinedAt!.toUtc().toIso8601String();
    } else {
      json[r'joined_at'] = null;
    }
    if (this.lastActiveAt != null) {
      json[r'last_active_at'] = this.lastActiveAt!.toUtc().toIso8601String();
    } else {
      json[r'last_active_at'] = null;
    }
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [WorkspaceMember] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WorkspaceMember? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "WorkspaceMember[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "WorkspaceMember[id]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "WorkspaceMember[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "WorkspaceMember[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'user'), 'Required key "WorkspaceMember[user]" is missing from JSON.');
        assert(json.containsKey(r'username'), 'Required key "WorkspaceMember[username]" is missing from JSON.');
        assert(json[r'username'] != null, 'Required key "WorkspaceMember[username]" has a null value in JSON.');
        assert(json.containsKey(r'user_email'), 'Required key "WorkspaceMember[user_email]" is missing from JSON.');
        assert(json[r'user_email'] != null, 'Required key "WorkspaceMember[user_email]" has a null value in JSON.');
        assert(json.containsKey(r'invited_by'), 'Required key "WorkspaceMember[invited_by]" is missing from JSON.');
        assert(json.containsKey(r'invited_by_username'), 'Required key "WorkspaceMember[invited_by_username]" is missing from JSON.');
        assert(json[r'invited_by_username'] != null, 'Required key "WorkspaceMember[invited_by_username]" has a null value in JSON.');
        assert(json.containsKey(r'invited_email'), 'Required key "WorkspaceMember[invited_email]" is missing from JSON.');
        assert(json[r'invited_email'] != null, 'Required key "WorkspaceMember[invited_email]" has a null value in JSON.');
        assert(json.containsKey(r'invitation_status'), 'Required key "WorkspaceMember[invitation_status]" is missing from JSON.');
        assert(json[r'invitation_status'] != null, 'Required key "WorkspaceMember[invitation_status]" has a null value in JSON.');
        assert(json.containsKey(r'joined_at'), 'Required key "WorkspaceMember[joined_at]" is missing from JSON.');
        assert(json.containsKey(r'last_active_at'), 'Required key "WorkspaceMember[last_active_at]" is missing from JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "WorkspaceMember[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "WorkspaceMember[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "WorkspaceMember[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "WorkspaceMember[updated_at]" has a null value in JSON.');
        return true;
      }());

      return WorkspaceMember(
        id: mapValueOfType<int>(json, r'id')!,
        workspace: mapValueOfType<int>(json, r'workspace')!,
        user: mapValueOfType<String>(json, r'user'),
        username: mapValueOfType<String>(json, r'username')!,
        userEmail: mapValueOfType<String>(json, r'user_email')!,
        role: RoleEnum.fromJson(json[r'role']),
        invitedBy: mapValueOfType<String>(json, r'invited_by'),
        invitedByUsername: mapValueOfType<String>(json, r'invited_by_username')!,
        invitedEmail: mapValueOfType<String>(json, r'invited_email')!,
        invitationStatus: InvitationStatusEnum.fromJson(json[r'invitation_status'])!,
        joinedAt: mapDateTime(json, r'joined_at', r''),
        lastActiveAt: mapDateTime(json, r'last_active_at', r''),
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
      );
    }
    return null;
  }

  static List<WorkspaceMember> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WorkspaceMember>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WorkspaceMember.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WorkspaceMember> mapFromJson(dynamic json) {
    final map = <String, WorkspaceMember>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WorkspaceMember.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WorkspaceMember-objects as value to a dart map
  static Map<String, List<WorkspaceMember>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WorkspaceMember>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WorkspaceMember.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'workspace',
    'user',
    'username',
    'user_email',
    'invited_by',
    'invited_by_username',
    'invited_email',
    'invitation_status',
    'joined_at',
    'last_active_at',
    'created_at',
    'updated_at',
  };
}

