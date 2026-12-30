//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PatchedNotificationRequest {
  /// Returns a new [PatchedNotificationRequest] instance.
  PatchedNotificationRequest({
    this.workspace,
    this.notificationType,
    this.title,
    this.message,
    this.isRead,
  });

  int? workspace;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  NotificationTypeEnum? notificationType;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? title;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? message;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isRead;

  @override
  bool operator ==(Object other) => identical(this, other) || other is PatchedNotificationRequest &&
    other.workspace == workspace &&
    other.notificationType == notificationType &&
    other.title == title &&
    other.message == message &&
    other.isRead == isRead;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (workspace == null ? 0 : workspace!.hashCode) +
    (notificationType == null ? 0 : notificationType!.hashCode) +
    (title == null ? 0 : title!.hashCode) +
    (message == null ? 0 : message!.hashCode) +
    (isRead == null ? 0 : isRead!.hashCode);

  @override
  String toString() => 'PatchedNotificationRequest[workspace=$workspace, notificationType=$notificationType, title=$title, message=$message, isRead=$isRead]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.workspace != null) {
      json[r'workspace'] = this.workspace;
    } else {
      json[r'workspace'] = null;
    }
    if (this.notificationType != null) {
      json[r'notification_type'] = this.notificationType;
    } else {
      json[r'notification_type'] = null;
    }
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
    if (this.message != null) {
      json[r'message'] = this.message;
    } else {
      json[r'message'] = null;
    }
    if (this.isRead != null) {
      json[r'is_read'] = this.isRead;
    } else {
      json[r'is_read'] = null;
    }
    return json;
  }

  /// Returns a new [PatchedNotificationRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PatchedNotificationRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return PatchedNotificationRequest(
        workspace: mapValueOfType<int>(json, r'workspace'),
        notificationType: NotificationTypeEnum.fromJson(json[r'notification_type']),
        title: mapValueOfType<String>(json, r'title'),
        message: mapValueOfType<String>(json, r'message'),
        isRead: mapValueOfType<bool>(json, r'is_read'),
      );
    }
    return null;
  }

  static List<PatchedNotificationRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PatchedNotificationRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PatchedNotificationRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PatchedNotificationRequest> mapFromJson(dynamic json) {
    final map = <String, PatchedNotificationRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PatchedNotificationRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PatchedNotificationRequest-objects as value to a dart map
  static Map<String, List<PatchedNotificationRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PatchedNotificationRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PatchedNotificationRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

