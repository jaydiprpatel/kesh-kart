//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class UserDeviceSession {
  /// Returns a new [UserDeviceSession] instance.
  UserDeviceSession({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.sessionKey,
    this.deviceName,
    this.ipAddress,
    this.location,
    this.lastActivity,
    this.isActive,
    required this.user,
  });

  int id;

  DateTime createdAt;

  DateTime updatedAt;

  String sessionKey;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? deviceName;

  String? ipAddress;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? location;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  DateTime? lastActivity;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isActive;

  String user;

  @override
  bool operator ==(Object other) => identical(this, other) || other is UserDeviceSession &&
    other.id == id &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.sessionKey == sessionKey &&
    other.deviceName == deviceName &&
    other.ipAddress == ipAddress &&
    other.location == location &&
    other.lastActivity == lastActivity &&
    other.isActive == isActive &&
    other.user == user;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (sessionKey.hashCode) +
    (deviceName == null ? 0 : deviceName!.hashCode) +
    (ipAddress == null ? 0 : ipAddress!.hashCode) +
    (location == null ? 0 : location!.hashCode) +
    (lastActivity == null ? 0 : lastActivity!.hashCode) +
    (isActive == null ? 0 : isActive!.hashCode) +
    (user.hashCode);

  @override
  String toString() => 'UserDeviceSession[id=$id, createdAt=$createdAt, updatedAt=$updatedAt, sessionKey=$sessionKey, deviceName=$deviceName, ipAddress=$ipAddress, location=$location, lastActivity=$lastActivity, isActive=$isActive, user=$user]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
      json[r'session_key'] = this.sessionKey;
    if (this.deviceName != null) {
      json[r'device_name'] = this.deviceName;
    } else {
      json[r'device_name'] = null;
    }
    if (this.ipAddress != null) {
      json[r'ip_address'] = this.ipAddress;
    } else {
      json[r'ip_address'] = null;
    }
    if (this.location != null) {
      json[r'location'] = this.location;
    } else {
      json[r'location'] = null;
    }
    if (this.lastActivity != null) {
      json[r'last_activity'] = this.lastActivity!.toUtc().toIso8601String();
    } else {
      json[r'last_activity'] = null;
    }
    if (this.isActive != null) {
      json[r'is_active'] = this.isActive;
    } else {
      json[r'is_active'] = null;
    }
      json[r'user'] = this.user;
    return json;
  }

  /// Returns a new [UserDeviceSession] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static UserDeviceSession? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "UserDeviceSession[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "UserDeviceSession[id]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "UserDeviceSession[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "UserDeviceSession[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "UserDeviceSession[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "UserDeviceSession[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'session_key'), 'Required key "UserDeviceSession[session_key]" is missing from JSON.');
        assert(json[r'session_key'] != null, 'Required key "UserDeviceSession[session_key]" has a null value in JSON.');
        assert(json.containsKey(r'user'), 'Required key "UserDeviceSession[user]" is missing from JSON.');
        assert(json[r'user'] != null, 'Required key "UserDeviceSession[user]" has a null value in JSON.');
        return true;
      }());

      return UserDeviceSession(
        id: mapValueOfType<int>(json, r'id')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
        sessionKey: mapValueOfType<String>(json, r'session_key')!,
        deviceName: mapValueOfType<String>(json, r'device_name'),
        ipAddress: mapValueOfType<String>(json, r'ip_address'),
        location: mapValueOfType<String>(json, r'location'),
        lastActivity: mapDateTime(json, r'last_activity', r''),
        isActive: mapValueOfType<bool>(json, r'is_active'),
        user: mapValueOfType<String>(json, r'user')!,
      );
    }
    return null;
  }

  static List<UserDeviceSession> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <UserDeviceSession>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = UserDeviceSession.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, UserDeviceSession> mapFromJson(dynamic json) {
    final map = <String, UserDeviceSession>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = UserDeviceSession.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of UserDeviceSession-objects as value to a dart map
  static Map<String, List<UserDeviceSession>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<UserDeviceSession>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = UserDeviceSession.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'created_at',
    'updated_at',
    'session_key',
    'user',
  };
}

