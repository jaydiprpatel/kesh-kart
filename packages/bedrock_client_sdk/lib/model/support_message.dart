//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SupportMessage {
  /// Returns a new [SupportMessage] instance.
  SupportMessage({
    required this.id,
    required this.sender,
    this.senderType,
    required this.body,
    this.html,
    this.attachments = const [],
    required this.createdAt,
    this.messageId,
  });

  int id;

  String sender;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SenderTypeEnum? senderType;

  String body;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? html;

  List<EmailAttachment> attachments;

  DateTime createdAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? messageId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SupportMessage &&
    other.id == id &&
    other.sender == sender &&
    other.senderType == senderType &&
    other.body == body &&
    other.html == html &&
    _deepEquality.equals(other.attachments, attachments) &&
    other.createdAt == createdAt &&
    other.messageId == messageId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (sender.hashCode) +
    (senderType == null ? 0 : senderType!.hashCode) +
    (body.hashCode) +
    (html == null ? 0 : html!.hashCode) +
    (attachments.hashCode) +
    (createdAt.hashCode) +
    (messageId == null ? 0 : messageId!.hashCode);

  @override
  String toString() => 'SupportMessage[id=$id, sender=$sender, senderType=$senderType, body=$body, html=$html, attachments=$attachments, createdAt=$createdAt, messageId=$messageId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'sender'] = this.sender;
    if (this.senderType != null) {
      json[r'sender_type'] = this.senderType;
    } else {
      json[r'sender_type'] = null;
    }
      json[r'body'] = this.body;
    if (this.html != null) {
      json[r'html'] = this.html;
    } else {
      json[r'html'] = null;
    }
      json[r'attachments'] = this.attachments;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
    if (this.messageId != null) {
      json[r'message_id'] = this.messageId;
    } else {
      json[r'message_id'] = null;
    }
    return json;
  }

  /// Returns a new [SupportMessage] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SupportMessage? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "SupportMessage[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "SupportMessage[id]" has a null value in JSON.');
        assert(json.containsKey(r'sender'), 'Required key "SupportMessage[sender]" is missing from JSON.');
        assert(json[r'sender'] != null, 'Required key "SupportMessage[sender]" has a null value in JSON.');
        assert(json.containsKey(r'body'), 'Required key "SupportMessage[body]" is missing from JSON.');
        assert(json[r'body'] != null, 'Required key "SupportMessage[body]" has a null value in JSON.');
        assert(json.containsKey(r'attachments'), 'Required key "SupportMessage[attachments]" is missing from JSON.');
        assert(json[r'attachments'] != null, 'Required key "SupportMessage[attachments]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "SupportMessage[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "SupportMessage[created_at]" has a null value in JSON.');
        return true;
      }());

      return SupportMessage(
        id: mapValueOfType<int>(json, r'id')!,
        sender: mapValueOfType<String>(json, r'sender')!,
        senderType: SenderTypeEnum.fromJson(json[r'sender_type']),
        body: mapValueOfType<String>(json, r'body')!,
        html: mapValueOfType<String>(json, r'html'),
        attachments: EmailAttachment.listFromJson(json[r'attachments']),
        createdAt: mapDateTime(json, r'created_at', r'')!,
        messageId: mapValueOfType<String>(json, r'message_id'),
      );
    }
    return null;
  }

  static List<SupportMessage> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SupportMessage>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SupportMessage.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SupportMessage> mapFromJson(dynamic json) {
    final map = <String, SupportMessage>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SupportMessage.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SupportMessage-objects as value to a dart map
  static Map<String, List<SupportMessage>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SupportMessage>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SupportMessage.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'sender',
    'body',
    'attachments',
    'created_at',
  };
}

