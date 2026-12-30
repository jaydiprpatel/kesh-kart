//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SmartRedirectRuleRequest {
  /// Returns a new [SmartRedirectRuleRequest] instance.
  SmartRedirectRuleRequest({
    required this.smartLink,
    this.priority,
    this.enabled,
    this.destinationUrl,
    required this.ruleType,
    this.conditions,
    this.fallback,
    this.description,
  });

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

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SmartRedirectRuleRequest &&
    other.smartLink == smartLink &&
    other.priority == priority &&
    other.enabled == enabled &&
    other.destinationUrl == destinationUrl &&
    other.ruleType == ruleType &&
    other.conditions == conditions &&
    other.fallback == fallback &&
    other.description == description;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (smartLink.hashCode) +
    (priority == null ? 0 : priority!.hashCode) +
    (enabled == null ? 0 : enabled!.hashCode) +
    (destinationUrl == null ? 0 : destinationUrl!.hashCode) +
    (ruleType.hashCode) +
    (conditions == null ? 0 : conditions!.hashCode) +
    (fallback == null ? 0 : fallback!.hashCode) +
    (description == null ? 0 : description!.hashCode);

  @override
  String toString() => 'SmartRedirectRuleRequest[smartLink=$smartLink, priority=$priority, enabled=$enabled, destinationUrl=$destinationUrl, ruleType=$ruleType, conditions=$conditions, fallback=$fallback, description=$description]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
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
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    return json;
  }

  /// Returns a new [SmartRedirectRuleRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SmartRedirectRuleRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'smart_link'), 'Required key "SmartRedirectRuleRequest[smart_link]" is missing from JSON.');
        assert(json[r'smart_link'] != null, 'Required key "SmartRedirectRuleRequest[smart_link]" has a null value in JSON.');
        assert(json.containsKey(r'rule_type'), 'Required key "SmartRedirectRuleRequest[rule_type]" is missing from JSON.');
        assert(json[r'rule_type'] != null, 'Required key "SmartRedirectRuleRequest[rule_type]" has a null value in JSON.');
        return true;
      }());

      return SmartRedirectRuleRequest(
        smartLink: mapValueOfType<int>(json, r'smart_link')!,
        priority: mapValueOfType<int>(json, r'priority'),
        enabled: mapValueOfType<bool>(json, r'enabled'),
        destinationUrl: PatchedSmartRedirectRuleRequestDestinationUrl.fromJson(json[r'destination_url']),
        ruleType: mapValueOfType<String>(json, r'rule_type')!,
        conditions: mapValueOfType<Object>(json, r'conditions'),
        fallback: mapValueOfType<bool>(json, r'fallback'),
        description: mapValueOfType<String>(json, r'description'),
      );
    }
    return null;
  }

  static List<SmartRedirectRuleRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SmartRedirectRuleRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SmartRedirectRuleRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SmartRedirectRuleRequest> mapFromJson(dynamic json) {
    final map = <String, SmartRedirectRuleRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SmartRedirectRuleRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SmartRedirectRuleRequest-objects as value to a dart map
  static Map<String, List<SmartRedirectRuleRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SmartRedirectRuleRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SmartRedirectRuleRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'smart_link',
    'rule_type',
  };
}

