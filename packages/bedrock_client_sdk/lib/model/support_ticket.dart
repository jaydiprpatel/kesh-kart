//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SupportTicket {
  /// Returns a new [SupportTicket] instance.
  SupportTicket({
    required this.id,
    required this.username,
    required this.assignedUsername,
    this.messages = const [],
    required this.createdAt,
    required this.updatedAt,
    required this.ticketNumber,
    this.customerEmail,
    this.customerName,
    required this.subject,
    this.description,
    this.status,
    this.priority,
    this.category,
    required this.source_,
    required this.user,
    this.workspace,
    this.organization,
    this.assignedUser,
  });

  int id;

  String username;

  String assignedUsername;

  List<SupportMessage> messages;

  DateTime createdAt;

  DateTime updatedAt;

  String? ticketNumber;

  PatchedSupportTicketRequestCustomerEmail? customerEmail;

  String? customerName;

  String subject;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SupportTicketStatusEnum? status;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  PriorityEnum? priority;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SupportTicketCategoryEnum? category;

  SourceEnum source_;

  String? user;

  int? workspace;

  int? organization;

  String? assignedUser;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SupportTicket &&
    other.id == id &&
    other.username == username &&
    other.assignedUsername == assignedUsername &&
    _deepEquality.equals(other.messages, messages) &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.ticketNumber == ticketNumber &&
    other.customerEmail == customerEmail &&
    other.customerName == customerName &&
    other.subject == subject &&
    other.description == description &&
    other.status == status &&
    other.priority == priority &&
    other.category == category &&
    other.source_ == source_ &&
    other.user == user &&
    other.workspace == workspace &&
    other.organization == organization &&
    other.assignedUser == assignedUser;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (username.hashCode) +
    (assignedUsername.hashCode) +
    (messages.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (ticketNumber == null ? 0 : ticketNumber!.hashCode) +
    (customerEmail == null ? 0 : customerEmail!.hashCode) +
    (customerName == null ? 0 : customerName!.hashCode) +
    (subject.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (priority == null ? 0 : priority!.hashCode) +
    (category == null ? 0 : category!.hashCode) +
    (source_.hashCode) +
    (user == null ? 0 : user!.hashCode) +
    (workspace == null ? 0 : workspace!.hashCode) +
    (organization == null ? 0 : organization!.hashCode) +
    (assignedUser == null ? 0 : assignedUser!.hashCode);

  @override
  String toString() => 'SupportTicket[id=$id, username=$username, assignedUsername=$assignedUsername, messages=$messages, createdAt=$createdAt, updatedAt=$updatedAt, ticketNumber=$ticketNumber, customerEmail=$customerEmail, customerName=$customerName, subject=$subject, description=$description, status=$status, priority=$priority, category=$category, source_=$source_, user=$user, workspace=$workspace, organization=$organization, assignedUser=$assignedUser]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'username'] = this.username;
      json[r'assigned_username'] = this.assignedUsername;
      json[r'messages'] = this.messages;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
    if (this.ticketNumber != null) {
      json[r'ticket_number'] = this.ticketNumber;
    } else {
      json[r'ticket_number'] = null;
    }
    if (this.customerEmail != null) {
      json[r'customer_email'] = this.customerEmail;
    } else {
      json[r'customer_email'] = null;
    }
    if (this.customerName != null) {
      json[r'customer_name'] = this.customerName;
    } else {
      json[r'customer_name'] = null;
    }
      json[r'subject'] = this.subject;
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.priority != null) {
      json[r'priority'] = this.priority;
    } else {
      json[r'priority'] = null;
    }
    if (this.category != null) {
      json[r'category'] = this.category;
    } else {
      json[r'category'] = null;
    }
      json[r'source'] = this.source_;
    if (this.user != null) {
      json[r'user'] = this.user;
    } else {
      json[r'user'] = null;
    }
    if (this.workspace != null) {
      json[r'workspace'] = this.workspace;
    } else {
      json[r'workspace'] = null;
    }
    if (this.organization != null) {
      json[r'organization'] = this.organization;
    } else {
      json[r'organization'] = null;
    }
    if (this.assignedUser != null) {
      json[r'assigned_user'] = this.assignedUser;
    } else {
      json[r'assigned_user'] = null;
    }
    return json;
  }

  /// Returns a new [SupportTicket] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SupportTicket? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "SupportTicket[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "SupportTicket[id]" has a null value in JSON.');
        assert(json.containsKey(r'username'), 'Required key "SupportTicket[username]" is missing from JSON.');
        assert(json[r'username'] != null, 'Required key "SupportTicket[username]" has a null value in JSON.');
        assert(json.containsKey(r'assigned_username'), 'Required key "SupportTicket[assigned_username]" is missing from JSON.');
        assert(json[r'assigned_username'] != null, 'Required key "SupportTicket[assigned_username]" has a null value in JSON.');
        assert(json.containsKey(r'messages'), 'Required key "SupportTicket[messages]" is missing from JSON.');
        assert(json[r'messages'] != null, 'Required key "SupportTicket[messages]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "SupportTicket[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "SupportTicket[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "SupportTicket[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "SupportTicket[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'ticket_number'), 'Required key "SupportTicket[ticket_number]" is missing from JSON.');
        assert(json.containsKey(r'subject'), 'Required key "SupportTicket[subject]" is missing from JSON.');
        assert(json[r'subject'] != null, 'Required key "SupportTicket[subject]" has a null value in JSON.');
        assert(json.containsKey(r'source'), 'Required key "SupportTicket[source]" is missing from JSON.');
        assert(json[r'source'] != null, 'Required key "SupportTicket[source]" has a null value in JSON.');
        assert(json.containsKey(r'user'), 'Required key "SupportTicket[user]" is missing from JSON.');
        return true;
      }());

      return SupportTicket(
        id: mapValueOfType<int>(json, r'id')!,
        username: mapValueOfType<String>(json, r'username')!,
        assignedUsername: mapValueOfType<String>(json, r'assigned_username')!,
        messages: SupportMessage.listFromJson(json[r'messages']),
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
        ticketNumber: mapValueOfType<String>(json, r'ticket_number'),
        customerEmail: PatchedSupportTicketRequestCustomerEmail.fromJson(json[r'customer_email']),
        customerName: mapValueOfType<String>(json, r'customer_name'),
        subject: mapValueOfType<String>(json, r'subject')!,
        description: mapValueOfType<String>(json, r'description'),
        status: SupportTicketStatusEnum.fromJson(json[r'status']),
        priority: PriorityEnum.fromJson(json[r'priority']),
        category: SupportTicketCategoryEnum.fromJson(json[r'category']),
        source_: SourceEnum.fromJson(json[r'source'])!,
        user: mapValueOfType<String>(json, r'user'),
        workspace: mapValueOfType<int>(json, r'workspace'),
        organization: mapValueOfType<int>(json, r'organization'),
        assignedUser: mapValueOfType<String>(json, r'assigned_user'),
      );
    }
    return null;
  }

  static List<SupportTicket> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SupportTicket>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SupportTicket.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SupportTicket> mapFromJson(dynamic json) {
    final map = <String, SupportTicket>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SupportTicket.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SupportTicket-objects as value to a dart map
  static Map<String, List<SupportTicket>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SupportTicket>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SupportTicket.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'username',
    'assigned_username',
    'messages',
    'created_at',
    'updated_at',
    'ticket_number',
    'subject',
    'source',
    'user',
  };
}

