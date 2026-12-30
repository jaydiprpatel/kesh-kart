//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AutomationWorkflowRequest {
  /// Returns a new [AutomationWorkflowRequest] instance.
  AutomationWorkflowRequest({
    required this.name,
    required this.triggerType,
    this.isActive,
    this.lastTriggered,
    required this.workspace,
  });

  String name;

  String triggerType;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isActive;

  DateTime? lastTriggered;

  int workspace;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AutomationWorkflowRequest &&
    other.name == name &&
    other.triggerType == triggerType &&
    other.isActive == isActive &&
    other.lastTriggered == lastTriggered &&
    other.workspace == workspace;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (name.hashCode) +
    (triggerType.hashCode) +
    (isActive == null ? 0 : isActive!.hashCode) +
    (lastTriggered == null ? 0 : lastTriggered!.hashCode) +
    (workspace.hashCode);

  @override
  String toString() => 'AutomationWorkflowRequest[name=$name, triggerType=$triggerType, isActive=$isActive, lastTriggered=$lastTriggered, workspace=$workspace]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'name'] = this.name;
      json[r'trigger_type'] = this.triggerType;
    if (this.isActive != null) {
      json[r'is_active'] = this.isActive;
    } else {
      json[r'is_active'] = null;
    }
    if (this.lastTriggered != null) {
      json[r'last_triggered'] = this.lastTriggered!.toUtc().toIso8601String();
    } else {
      json[r'last_triggered'] = null;
    }
      json[r'workspace'] = this.workspace;
    return json;
  }

  /// Returns a new [AutomationWorkflowRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AutomationWorkflowRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'name'), 'Required key "AutomationWorkflowRequest[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "AutomationWorkflowRequest[name]" has a null value in JSON.');
        assert(json.containsKey(r'trigger_type'), 'Required key "AutomationWorkflowRequest[trigger_type]" is missing from JSON.');
        assert(json[r'trigger_type'] != null, 'Required key "AutomationWorkflowRequest[trigger_type]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "AutomationWorkflowRequest[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "AutomationWorkflowRequest[workspace]" has a null value in JSON.');
        return true;
      }());

      return AutomationWorkflowRequest(
        name: mapValueOfType<String>(json, r'name')!,
        triggerType: mapValueOfType<String>(json, r'trigger_type')!,
        isActive: mapValueOfType<bool>(json, r'is_active'),
        lastTriggered: mapDateTime(json, r'last_triggered', r''),
        workspace: mapValueOfType<int>(json, r'workspace')!,
      );
    }
    return null;
  }

  static List<AutomationWorkflowRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AutomationWorkflowRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AutomationWorkflowRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AutomationWorkflowRequest> mapFromJson(dynamic json) {
    final map = <String, AutomationWorkflowRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AutomationWorkflowRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AutomationWorkflowRequest-objects as value to a dart map
  static Map<String, List<AutomationWorkflowRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AutomationWorkflowRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AutomationWorkflowRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'name',
    'trigger_type',
    'workspace',
  };
}

