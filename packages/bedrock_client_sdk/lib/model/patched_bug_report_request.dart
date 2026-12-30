//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PatchedBugReportRequest {
  /// Returns a new [PatchedBugReportRequest] instance.
  PatchedBugReportRequest({
    this.title,
    this.description,
    this.logs,
    this.browserInfo,
    this.workspace,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? title;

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
  bool operator ==(Object other) => identical(this, other) || other is PatchedBugReportRequest &&
    other.title == title &&
    other.description == description &&
    other.logs == logs &&
    other.browserInfo == browserInfo &&
    other.workspace == workspace;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (title == null ? 0 : title!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (logs == null ? 0 : logs!.hashCode) +
    (browserInfo == null ? 0 : browserInfo!.hashCode) +
    (workspace == null ? 0 : workspace!.hashCode);

  @override
  String toString() => 'PatchedBugReportRequest[title=$title, description=$description, logs=$logs, browserInfo=$browserInfo, workspace=$workspace]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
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

  /// Returns a new [PatchedBugReportRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PatchedBugReportRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return PatchedBugReportRequest(
        title: mapValueOfType<String>(json, r'title'),
        description: mapValueOfType<String>(json, r'description'),
        logs: mapValueOfType<String>(json, r'logs'),
        browserInfo: mapValueOfType<String>(json, r'browser_info'),
        workspace: mapValueOfType<int>(json, r'workspace'),
      );
    }
    return null;
  }

  static List<PatchedBugReportRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PatchedBugReportRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PatchedBugReportRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PatchedBugReportRequest> mapFromJson(dynamic json) {
    final map = <String, PatchedBugReportRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PatchedBugReportRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PatchedBugReportRequest-objects as value to a dart map
  static Map<String, List<PatchedBugReportRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PatchedBugReportRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PatchedBugReportRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

