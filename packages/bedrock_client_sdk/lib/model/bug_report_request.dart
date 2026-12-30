//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class BugReportRequest {
  /// Returns a new [BugReportRequest] instance.
  BugReportRequest({
    required this.title,
    required this.description,
    this.logs,
    this.browserInfo,
    this.workspace,
  });

  String title;

  String description;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? logs;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? browserInfo;

  int? workspace;

  @override
  bool operator ==(Object other) => identical(this, other) || other is BugReportRequest &&
    other.title == title &&
    other.description == description &&
    other.logs == logs &&
    other.browserInfo == browserInfo &&
    other.workspace == workspace;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (title.hashCode) +
    (description.hashCode) +
    (logs == null ? 0 : logs!.hashCode) +
    (browserInfo == null ? 0 : browserInfo!.hashCode) +
    (workspace == null ? 0 : workspace!.hashCode);

  @override
  String toString() => 'BugReportRequest[title=$title, description=$description, logs=$logs, browserInfo=$browserInfo, workspace=$workspace]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'title'] = this.title;
      json[r'description'] = this.description;
    if (this.logs != null) {
      json[r'logs'] = this.logs;
    } else {
      json[r'logs'] = null;
    }
    if (this.browserInfo != null) {
      json[r'browser_info'] = this.browserInfo;
    } else {
      json[r'browser_info'] = null;
    }
    if (this.workspace != null) {
      json[r'workspace'] = this.workspace;
    } else {
      json[r'workspace'] = null;
    }
    return json;
  }

  /// Returns a new [BugReportRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static BugReportRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'title'), 'Required key "BugReportRequest[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "BugReportRequest[title]" has a null value in JSON.');
        assert(json.containsKey(r'description'), 'Required key "BugReportRequest[description]" is missing from JSON.');
        assert(json[r'description'] != null, 'Required key "BugReportRequest[description]" has a null value in JSON.');
        return true;
      }());

      return BugReportRequest(
        title: mapValueOfType<String>(json, r'title')!,
        description: mapValueOfType<String>(json, r'description')!,
        logs: mapValueOfType<String>(json, r'logs'),
        browserInfo: mapValueOfType<String>(json, r'browser_info'),
        workspace: mapValueOfType<int>(json, r'workspace'),
      );
    }
    return null;
  }

  static List<BugReportRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <BugReportRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = BugReportRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, BugReportRequest> mapFromJson(dynamic json) {
    final map = <String, BugReportRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = BugReportRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of BugReportRequest-objects as value to a dart map
  static Map<String, List<BugReportRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<BugReportRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = BugReportRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'title',
    'description',
  };
}

