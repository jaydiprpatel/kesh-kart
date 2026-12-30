//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PatchedAutomationWorkflowRequest {
  /// Returns a new [PatchedAutomationWorkflowRequest] instance.
  PatchedAutomationWorkflowRequest({
    this.name,
    this.triggerType,
    this.isActive,
    this.lastTriggered,
    this.workspace,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? triggerType;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isActive;

  DateTime? lastTriggered;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? workspace;

  @override
  bool operator ==(Object other) => identical(this, other) || other is PatchedAutomationWorkflowRequest &&
    other.name == name &&
    other.triggerType == triggerType &&
    other.isActive == isActive &&
    other.lastTriggered == lastTriggered &&
    other.workspace == workspace;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (name == null ? 0 : name!.hashCode) +
    (triggerType == null ? 0 : triggerType!.hashCode) +
    (isActive == null ? 0 : isActive!.hashCode) +
    (lastTriggered == null ? 0 : lastTriggered!.hashCode) +
    (workspace == null ? 0 : workspace!.hashCode);

  @override
  String toString() => 'PatchedAutomationWorkflowRequest[name=$name, triggerType=$triggerType, isActive=$isActive, lastTriggered=$lastTriggered, workspace=$workspace]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.triggerType != null) {
      json[r'trigger_type'] = this.triggerType;
    } else {
      json[r'trigger_type'] = null;
    }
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
    if (this.workspace != null) {
      json[r'workspace'] = this.workspace;
    } else {
      json[r'workspace'] = null;
    }
    return json;
  }

  /// Returns a new [PatchedAutomationWorkflowRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PatchedAutomationWorkflowRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return PatchedAutomationWorkflowRequest(
        name: mapValueOfType<String>(json, r'name'),
        triggerType: mapValueOfType<String>(json, r'trigger_type'),
        isActive: mapValueOfType<bool>(json, r'is_active'),
        lastTriggered: mapDateTime(json, r'last_triggered', r''),
        workspace: mapValueOfType<int>(json, r'workspace'),
      );
    }
    return null;
  }

  static List<PatchedAutomationWorkflowRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PatchedAutomationWorkflowRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PatchedAutomationWorkflowRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PatchedAutomationWorkflowRequest> mapFromJson(dynamic json) {
    final map = <String, PatchedAutomationWorkflowRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PatchedAutomationWorkflowRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PatchedAutomationWorkflowRequest-objects as value to a dart map
  static Map<String, List<PatchedAutomationWorkflowRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PatchedAutomationWorkflowRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PatchedAutomationWorkflowRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

