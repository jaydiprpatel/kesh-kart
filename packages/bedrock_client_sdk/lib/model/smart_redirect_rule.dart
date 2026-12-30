//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SmartRedirectRule {
  /// Returns a new [SmartRedirectRule] instance.
  SmartRedirectRule({
    required this.id,
    required this.smartLink,
    this.priority,
    this.enabled,
    this.destinationUrl,
    required this.ruleType,
    this.conditions,
    this.fallback,
    required this.executionCount,
    required this.lastTriggered,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;

  int smartLink;

  /// Minimum value: -9223372036854775808
  /// Maximum value: 9223372036854775807
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? priority;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? enabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  PatchedSmartRedirectRuleRequestDestinationUrl? destinationUrl;

  String ruleType;

  Object? conditions;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? fallback;

  int executionCount;

  DateTime? lastTriggered;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SmartRedirectRule &&
    other.id == id &&
    other.smartLink == smartLink &&
    other.priority == priority &&
    other.enabled == enabled &&
    other.destinationUrl == destinationUrl &&
    other.ruleType == ruleType &&
    other.conditions == conditions &&
    other.fallback == fallback &&
    other.executionCount == executionCount &&
    other.lastTriggered == lastTriggered &&
    other.description == description &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (smartLink.hashCode) +
    (priority == null ? 0 : priority!.hashCode) +
    (enabled == null ? 0 : enabled!.hashCode) +
    (destinationUrl == null ? 0 : destinationUrl!.hashCode) +
    (ruleType.hashCode) +
    (conditions == null ? 0 : conditions!.hashCode) +
    (fallback == null ? 0 : fallback!.hashCode) +
    (executionCount.hashCode) +
    (lastTriggered == null ? 0 : lastTriggered!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'SmartRedirectRule[id=$id, smartLink=$smartLink, priority=$priority, enabled=$enabled, destinationUrl=$destinationUrl, ruleType=$ruleType, conditions=$conditions, fallback=$fallback, executionCount=$executionCount, lastTriggered=$lastTriggered, description=$description, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'smart_link'] = this.smartLink;
    if (this.priority != null) {
      json[r'priority'] = this.priority;
    } else {
      json[r'priority'] = null;
    }
    if (this.enabled != null) {
      json[r'enabled'] = this.enabled;
    } else {
      json[r'enabled'] = null;
    }
    if (this.destinationUrl != null) {
      json[r'destination_url'] = this.destinationUrl;
    } else {
      json[r'destination_url'] = null;
    }
      json[r'rule_type'] = this.ruleType;
    if (this.conditions != null) {
      json[r'conditions'] = this.conditions;
    } else {
      json[r'conditions'] = null;
    }
    if (this.fallback != null) {
      json[r'fallback'] = this.fallback;
    } else {
      json[r'fallback'] = null;
    }
      json[r'execution_count'] = this.executionCount;
    if (this.lastTriggered != null) {
      json[r'last_triggered'] = this.lastTriggered!.toUtc().toIso8601String();
    } else {
      json[r'last_triggered'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [SmartRedirectRule] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SmartRedirectRule? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "SmartRedirectRule[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "SmartRedirectRule[id]" has a null value in JSON.');
        assert(json.containsKey(r'smart_link'), 'Required key "SmartRedirectRule[smart_link]" is missing from JSON.');
        assert(json[r'smart_link'] != null, 'Required key "SmartRedirectRule[smart_link]" has a null value in JSON.');
        assert(json.containsKey(r'rule_type'), 'Required key "SmartRedirectRule[rule_type]" is missing from JSON.');
        assert(json[r'rule_type'] != null, 'Required key "SmartRedirectRule[rule_type]" has a null value in JSON.');
        assert(json.containsKey(r'execution_count'), 'Required key "SmartRedirectRule[execution_count]" is missing from JSON.');
        assert(json[r'execution_count'] != null, 'Required key "SmartRedirectRule[execution_count]" has a null value in JSON.');
        assert(json.containsKey(r'last_triggered'), 'Required key "SmartRedirectRule[last_triggered]" is missing from JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "SmartRedirectRule[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "SmartRedirectRule[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "SmartRedirectRule[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "SmartRedirectRule[updated_at]" has a null value in JSON.');
        return true;
      }());

      return SmartRedirectRule(
        id: mapValueOfType<int>(json, r'id')!,
        smartLink: mapValueOfType<int>(json, r'smart_link')!,
        priority: mapValueOfType<int>(json, r'priority'),
        enabled: mapValueOfType<bool>(json, r'enabled'),
        destinationUrl: PatchedSmartRedirectRuleRequestDestinationUrl.fromJson(json[r'destination_url']),
        ruleType: mapValueOfType<String>(json, r'rule_type')!,
        conditions: mapValueOfType<Object>(json, r'conditions'),
        fallback: mapValueOfType<bool>(json, r'fallback'),
        executionCount: mapValueOfType<int>(json, r'execution_count')!,
        lastTriggered: mapDateTime(json, r'last_triggered', r''),
        description: mapValueOfType<String>(json, r'description'),
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
      );
    }
    return null;
  }

  static List<SmartRedirectRule> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SmartRedirectRule>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SmartRedirectRule.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SmartRedirectRule> mapFromJson(dynamic json) {
    final map = <String, SmartRedirectRule>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SmartRedirectRule.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SmartRedirectRule-objects as value to a dart map
  static Map<String, List<SmartRedirectRule>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SmartRedirectRule>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SmartRedirectRule.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'smart_link',
    'rule_type',
    'execution_count',
    'last_triggered',
    'created_at',
    'updated_at',
  };
}

