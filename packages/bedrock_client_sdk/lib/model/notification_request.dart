//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class NotificationRequest {
  /// Returns a new [NotificationRequest] instance.
  NotificationRequest({
    this.workspace,
    required this.notificationType,
    required this.title,
    required this.message,
    this.isRead,
  });

  int? workspace;

  NotificationTypeEnum notificationType;

  String title;

  String message;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isRead;

  @override
  bool operator ==(Object other) => identical(this, other) || other is NotificationRequest &&
    other.workspace == workspace &&
    other.notificationType == notificationType &&
    other.title == title &&
    other.message == message &&
    other.isRead == isRead;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (workspace == null ? 0 : workspace!.hashCode) +
    (notificationType.hashCode) +
    (title.hashCode) +
    (message.hashCode) +
    (isRead == null ? 0 : isRead!.hashCode);

  @override
  String toString() => 'NotificationRequest[workspace=$workspace, notificationType=$notificationType, title=$title, message=$message, isRead=$isRead]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.workspace != null) {
      json[r'workspace'] = this.workspace;
    } else {
      json[r'workspace'] = null;
    }
      json[r'notification_type'] = this.notificationType;
      json[r'title'] = this.title;
      json[r'message'] = this.message;
    if (this.isRead != null) {
      json[r'is_read'] = this.isRead;
    } else {
      json[r'is_read'] = null;
    }
    return json;
  }

  /// Returns a new [NotificationRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static NotificationRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'notification_type'), 'Required key "NotificationRequest[notification_type]" is missing from JSON.');
        assert(json[r'notification_type'] != null, 'Required key "NotificationRequest[notification_type]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "NotificationRequest[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "NotificationRequest[title]" has a null value in JSON.');
        assert(json.containsKey(r'message'), 'Required key "NotificationRequest[message]" is missing from JSON.');
        assert(json[r'message'] != null, 'Required key "NotificationRequest[message]" has a null value in JSON.');
        return true;
      }());

      return NotificationRequest(
        workspace: mapValueOfType<int>(json, r'workspace'),
        notificationType: NotificationTypeEnum.fromJson(json[r'notification_type'])!,
        title: mapValueOfType<String>(json, r'title')!,
        message: mapValueOfType<String>(json, r'message')!,
        isRead: mapValueOfType<bool>(json, r'is_read'),
      );
    }
    return null;
  }

  static List<NotificationRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <NotificationRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = NotificationRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, NotificationRequest> mapFromJson(dynamic json) {
    final map = <String, NotificationRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = NotificationRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of NotificationRequest-objects as value to a dart map
  static Map<String, List<NotificationRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<NotificationRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = NotificationRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'notification_type',
    'title',
    'message',
  };
}

