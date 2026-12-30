//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AutomationActionRequest {
  /// Returns a new [AutomationActionRequest] instance.
  AutomationActionRequest({
    required this.actionType,
    this.payload,
    required this.workflow,
  });

  String actionType;

  Object? payload;

  int workflow;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AutomationActionRequest &&
    other.actionType == actionType &&
    other.payload == payload &&
    other.workflow == workflow;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (actionType.hashCode) +
    (payload == null ? 0 : payload!.hashCode) +
    (workflow.hashCode);

  @override
  String toString() => 'AutomationActionRequest[actionType=$actionType, payload=$payload, workflow=$workflow]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'action_type'] = this.actionType;
    if (this.payload != null) {
      json[r'payload'] = this.payload;
    } else {
      json[r'payload'] = null;
    }
      json[r'workflow'] = this.workflow;
    return json;
  }

  /// Returns a new [AutomationActionRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AutomationActionRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'action_type'), 'Required key "AutomationActionRequest[action_type]" is missing from JSON.');
        assert(json[r'action_type'] != null, 'Required key "AutomationActionRequest[action_type]" has a null value in JSON.');
        assert(json.containsKey(r'workflow'), 'Required key "AutomationActionRequest[workflow]" is missing from JSON.');
        assert(json[r'workflow'] != null, 'Required key "AutomationActionRequest[workflow]" has a null value in JSON.');
        return true;
      }());

      return AutomationActionRequest(
        actionType: mapValueOfType<String>(json, r'action_type')!,
        payload: mapValueOfType<Object>(json, r'payload'),
        workflow: mapValueOfType<int>(json, r'workflow')!,
      );
    }
    return null;
  }

  static List<AutomationActionRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AutomationActionRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AutomationActionRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AutomationActionRequest> mapFromJson(dynamic json) {
    final map = <String, AutomationActionRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AutomationActionRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AutomationActionRequest-objects as value to a dart map
  static Map<String, List<AutomationActionRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AutomationActionRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AutomationActionRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'action_type',
    'workflow',
  };
}

