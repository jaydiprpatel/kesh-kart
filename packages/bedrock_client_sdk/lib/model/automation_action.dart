//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class AutomationAction {
  /// Returns a new [AutomationAction] instance.
  AutomationAction({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.actionType,
    this.payload,
    required this.workflow,
  });

  int id;

  DateTime createdAt;

  DateTime updatedAt;

  String actionType;

  Object? payload;

  int workflow;

  @override
  bool operator ==(Object other) => identical(this, other) || other is AutomationAction &&
    other.id == id &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.actionType == actionType &&
    other.payload == payload &&
    other.workflow == workflow;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (actionType.hashCode) +
    (payload == null ? 0 : payload!.hashCode) +
    (workflow.hashCode);

  @override
  String toString() => 'AutomationAction[id=$id, createdAt=$createdAt, updatedAt=$updatedAt, actionType=$actionType, payload=$payload, workflow=$workflow]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
      json[r'action_type'] = this.actionType;
    if (this.payload != null) {
      json[r'payload'] = this.payload;
    } else {
      json[r'payload'] = null;
    }
      json[r'workflow'] = this.workflow;
    return json;
  }

  /// Returns a new [AutomationAction] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static AutomationAction? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "AutomationAction[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "AutomationAction[id]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "AutomationAction[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "AutomationAction[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "AutomationAction[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "AutomationAction[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'action_type'), 'Required key "AutomationAction[action_type]" is missing from JSON.');
        assert(json[r'action_type'] != null, 'Required key "AutomationAction[action_type]" has a null value in JSON.');
        assert(json.containsKey(r'workflow'), 'Required key "AutomationAction[workflow]" is missing from JSON.');
        assert(json[r'workflow'] != null, 'Required key "AutomationAction[workflow]" has a null value in JSON.');
        return true;
      }());

      return AutomationAction(
        id: mapValueOfType<int>(json, r'id')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
        actionType: mapValueOfType<String>(json, r'action_type')!,
        payload: mapValueOfType<Object>(json, r'payload'),
        workflow: mapValueOfType<int>(json, r'workflow')!,
      );
    }
    return null;
  }

  static List<AutomationAction> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <AutomationAction>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = AutomationAction.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, AutomationAction> mapFromJson(dynamic json) {
    final map = <String, AutomationAction>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = AutomationAction.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of AutomationAction-objects as value to a dart map
  static Map<String, List<AutomationAction>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<AutomationAction>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = AutomationAction.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'created_at',
    'updated_at',
    'action_type',
    'workflow',
  };
}

