//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Incident {
  /// Returns a new [Incident] instance.
  Incident({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.title,
    required this.description,
    this.status,
    this.severity,
    this.resolvedAt,
  });

  int id;

  DateTime createdAt;

  DateTime updatedAt;

  String title;

  String description;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  IncidentStatusEnum? status;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SeverityEnum? severity;

  DateTime? resolvedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Incident &&
    other.id == id &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.title == title &&
    other.description == description &&
    other.status == status &&
    other.severity == severity &&
    other.resolvedAt == resolvedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (title.hashCode) +
    (description.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (severity == null ? 0 : severity!.hashCode) +
    (resolvedAt == null ? 0 : resolvedAt!.hashCode);

  @override
  String toString() => 'Incident[id=$id, createdAt=$createdAt, updatedAt=$updatedAt, title=$title, description=$description, status=$status, severity=$severity, resolvedAt=$resolvedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
      json[r'title'] = this.title;
      json[r'description'] = this.description;
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.severity != null) {
      json[r'severity'] = this.severity;
    } else {
      json[r'severity'] = null;
    }
    if (this.resolvedAt != null) {
      json[r'resolved_at'] = this.resolvedAt!.toUtc().toIso8601String();
    } else {
      json[r'resolved_at'] = null;
    }
    return json;
  }

  /// Returns a new [Incident] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Incident? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "Incident[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "Incident[id]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "Incident[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "Incident[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "Incident[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "Incident[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'title'), 'Required key "Incident[title]" is missing from JSON.');
        assert(json[r'title'] != null, 'Required key "Incident[title]" has a null value in JSON.');
        assert(json.containsKey(r'description'), 'Required key "Incident[description]" is missing from JSON.');
        assert(json[r'description'] != null, 'Required key "Incident[description]" has a null value in JSON.');
        return true;
      }());

      return Incident(
        id: mapValueOfType<int>(json, r'id')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
        title: mapValueOfType<String>(json, r'title')!,
        description: mapValueOfType<String>(json, r'description')!,
        status: IncidentStatusEnum.fromJson(json[r'status']),
        severity: SeverityEnum.fromJson(json[r'severity']),
        resolvedAt: mapDateTime(json, r'resolved_at', r''),
      );
    }
    return null;
  }

  static List<Incident> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Incident>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Incident.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Incident> mapFromJson(dynamic json) {
    final map = <String, Incident>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Incident.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Incident-objects as value to a dart map
  static Map<String, List<Incident>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Incident>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Incident.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'created_at',
    'updated_at',
    'title',
    'description',
  };
}

