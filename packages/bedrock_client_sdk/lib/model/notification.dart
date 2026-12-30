//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Notification {
  /// Returns a new [Notification] instance.
  Notification({
    required this.id,
    this.workspace,
    required this.user,
    required this.notificationType,
    required this.title,
    required this.message,
    this.isRead,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;

  int? workspace;

  String user;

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

  DateTime createdAt;

  DateTime updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Notification &&
    other.id == id &&
    other.workspace == workspace &&
    other.user == user &&
    other.notificationType == notificationType &&
    other.title == title &&
    other.message == message &&
    other.isRead == isRead &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (workspace == null ? 0 : workspace!.hashCode) +
    (user.hashCode) +
    (notificationType.hashCode) +
    (title.hashCode) +
    (message.hashCode) +
    (isRead == null ? 0 : isRead!.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'Notification[id=$id, workspace=$workspace, user=$user, notificationType=$notificationType, title=$title, message=$message, isRead=$isRead, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
    if (this.workspace != null) {
      json[r'workspace'] = this.workspace;
    } else {
      json[r'workspace'] = null;
    }
      json[r'user'] = this.user;
      json[r'notification_type'] = this.notificationType;
      json[r'title'] = this.title;
      json[r'message'] = this.message;
    if (this.isRead != null) {
      json[r'is_read'] = this.isRead;
    } else {
      json[r'is_read'] = null;
    }
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [Notification] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Notification? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "Notification[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "Notification[id]" has a null value in JSON.');
        assert(json.containsKey(r'user'), 'Required key "Notification[user]" is missing from JSON.');
        assert(json[r'user'] != null, 'Required key "Notification[user]" has a null value in JSON.');
        assert(json.containsKey(r'notification_type'), 'Required key "Notification[notification_type]" is missing from JSON.');
        assert(json[r'notification_type'] != null, 'Required key "Notification[notification_type]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "Notification[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "Notification[title]" has a null value in JSON.');
        assert(json.containsKey(r'message'), 'Required key "Notification[message]" is missing from JSON.');
        assert(json[r'message'] != null, 'Required key "Notification[message]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "Notification[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "Notification[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "Notification[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "Notification[updated_at]" has a null value in JSON.');
        return true;
      }());

      return Notification(
        id: mapValueOfType<int>(json, r'id')!,
        workspace: mapValueOfType<int>(json, r'workspace'),
        user: mapValueOfType<String>(json, r'user')!,
        notificationType: NotificationTypeEnum.fromJson(json[r'notification_type'])!,
        title: mapValueOfType<String>(json, r'title')!,
        message: mapValueOfType<String>(json, r'message')!,
        isRead: mapValueOfType<bool>(json, r'is_read'),
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
      );
    }
    return null;
  }

  static List<Notification> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Notification>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Notification.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Notification> mapFromJson(dynamic json) {
    final map = <String, Notification>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Notification.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Notification-objects as value to a dart map
  static Map<String, List<Notification>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Notification>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Notification.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'user',
    'notification_type',
    'title',
    'message',
    'created_at',
    'updated_at',
  };
}

