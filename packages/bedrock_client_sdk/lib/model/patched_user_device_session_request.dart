//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PatchedUserDeviceSessionRequest {
  /// Returns a new [PatchedUserDeviceSessionRequest] instance.
  PatchedUserDeviceSessionRequest({
    this.sessionKey,
    this.deviceName,
    this.ipAddress,
    this.location,
    this.lastActivity,
    this.isActive,
    this.user,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sessionKey;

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

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? user;

  @override
  bool operator ==(Object other) => identical(this, other) || other is PatchedUserDeviceSessionRequest &&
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
    (sessionKey == null ? 0 : sessionKey!.hashCode) +
    (deviceName == null ? 0 : deviceName!.hashCode) +
    (ipAddress == null ? 0 : ipAddress!.hashCode) +
    (location == null ? 0 : location!.hashCode) +
    (lastActivity == null ? 0 : lastActivity!.hashCode) +
    (isActive == null ? 0 : isActive!.hashCode) +
    (user == null ? 0 : user!.hashCode);

  @override
  String toString() => 'PatchedUserDeviceSessionRequest[sessionKey=$sessionKey, deviceName=$deviceName, ipAddress=$ipAddress, location=$location, lastActivity=$lastActivity, isActive=$isActive, user=$user]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.sessionKey != null) {
      json[r'session_key'] = this.sessionKey;
    } else {
      json[r'session_key'] = null;
    }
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
    if (this.user != null) {
      json[r'user'] = this.user;
    } else {
      json[r'user'] = null;
    }
    return json;
  }

  /// Returns a new [PatchedUserDeviceSessionRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PatchedUserDeviceSessionRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return PatchedUserDeviceSessionRequest(
        sessionKey: mapValueOfType<String>(json, r'session_key'),
        deviceName: mapValueOfType<String>(json, r'device_name'),
        ipAddress: mapValueOfType<String>(json, r'ip_address'),
        location: mapValueOfType<String>(json, r'location'),
        lastActivity: mapDateTime(json, r'last_activity', r''),
        isActive: mapValueOfType<bool>(json, r'is_active'),
        user: mapValueOfType<String>(json, r'user'),
      );
    }
    return null;
  }

  static List<PatchedUserDeviceSessionRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PatchedUserDeviceSessionRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PatchedUserDeviceSessionRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PatchedUserDeviceSessionRequest> mapFromJson(dynamic json) {
    final map = <String, PatchedUserDeviceSessionRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PatchedUserDeviceSessionRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PatchedUserDeviceSessionRequest-objects as value to a dart map
  static Map<String, List<PatchedUserDeviceSessionRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PatchedUserDeviceSessionRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PatchedUserDeviceSessionRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

