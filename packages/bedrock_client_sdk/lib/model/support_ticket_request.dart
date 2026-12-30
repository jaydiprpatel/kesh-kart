//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SupportTicketRequest {
  /// Returns a new [SupportTicketRequest] instance.
  SupportTicketRequest({
    this.customerEmail,
    this.customerName,
    required this.subject,
    this.description,
    this.status,
    this.priority,
    this.category,
    this.workspace,
    this.organization,
    this.assignedUser,
  });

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

  int? workspace;

  int? organization;

  String? assignedUser;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SupportTicketRequest &&
    other.customerEmail == customerEmail &&
    other.customerName == customerName &&
    other.subject == subject &&
    other.description == description &&
    other.status == status &&
    other.priority == priority &&
    other.category == category &&
    other.workspace == workspace &&
    other.organization == organization &&
    other.assignedUser == assignedUser;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (customerEmail == null ? 0 : customerEmail!.hashCode) +
    (customerName == null ? 0 : customerName!.hashCode) +
    (subject.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (priority == null ? 0 : priority!.hashCode) +
    (category == null ? 0 : category!.hashCode) +
    (workspace == null ? 0 : workspace!.hashCode) +
    (organization == null ? 0 : organization!.hashCode) +
    (assignedUser == null ? 0 : assignedUser!.hashCode);

  @override
  String toString() => 'SupportTicketRequest[customerEmail=$customerEmail, customerName=$customerName, subject=$subject, description=$description, status=$status, priority=$priority, category=$category, workspace=$workspace, organization=$organization, assignedUser=$assignedUser]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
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

  /// Returns a new [SupportTicketRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SupportTicketRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'subject'), 'Required key "SupportTicketRequest[subject]" is missing from JSON.');
        assert(json[r'subject'] != null, 'Required key "SupportTicketRequest[subject]" has a null value in JSON.');
        return true;
      }());

      return SupportTicketRequest(
        customerEmail: PatchedSupportTicketRequestCustomerEmail.fromJson(json[r'customer_email']),
        customerName: mapValueOfType<String>(json, r'customer_name'),
        subject: mapValueOfType<String>(json, r'subject')!,
        description: mapValueOfType<String>(json, r'description'),
        status: SupportTicketStatusEnum.fromJson(json[r'status']),
        priority: PriorityEnum.fromJson(json[r'priority']),
        category: SupportTicketCategoryEnum.fromJson(json[r'category']),
        workspace: mapValueOfType<int>(json, r'workspace'),
        organization: mapValueOfType<int>(json, r'organization'),
        assignedUser: mapValueOfType<String>(json, r'assigned_user'),
      );
    }
    return null;
  }

  static List<SupportTicketRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SupportTicketRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SupportTicketRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SupportTicketRequest> mapFromJson(dynamic json) {
    final map = <String, SupportTicketRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SupportTicketRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SupportTicketRequest-objects as value to a dart map
  static Map<String, List<SupportTicketRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SupportTicketRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SupportTicketRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'subject',
  };
}

