//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ABExperiment {
  /// Returns a new [ABExperiment] instance.
  ABExperiment({
    required this.id,
    this.variants = const [],
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    this.status,
    this.winnerVariant,
    this.confidenceScore,
    this.statSignificance,
    required this.workspace,
    required this.smartLink,
  });

  int id;

  List<ABVariant> variants;

  DateTime createdAt;

  DateTime updatedAt;

  String name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? winnerVariant;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  double? confidenceScore;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? statSignificance;

  int workspace;

  int smartLink;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ABExperiment &&
    other.id == id &&
    _deepEquality.equals(other.variants, variants) &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.name == name &&
    other.status == status &&
    other.winnerVariant == winnerVariant &&
    other.confidenceScore == confidenceScore &&
    other.statSignificance == statSignificance &&
    other.workspace == workspace &&
    other.smartLink == smartLink;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (variants.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (name.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (winnerVariant == null ? 0 : winnerVariant!.hashCode) +
    (confidenceScore == null ? 0 : confidenceScore!.hashCode) +
    (statSignificance == null ? 0 : statSignificance!.hashCode) +
    (workspace.hashCode) +
    (smartLink.hashCode);

  @override
  String toString() => 'ABExperiment[id=$id, variants=$variants, createdAt=$createdAt, updatedAt=$updatedAt, name=$name, status=$status, winnerVariant=$winnerVariant, confidenceScore=$confidenceScore, statSignificance=$statSignificance, workspace=$workspace, smartLink=$smartLink]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'variants'] = this.variants;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
      json[r'name'] = this.name;
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.winnerVariant != null) {
      json[r'winner_variant'] = this.winnerVariant;
    } else {
      json[r'winner_variant'] = null;
    }
    if (this.confidenceScore != null) {
      json[r'confidence_score'] = this.confidenceScore;
    } else {
      json[r'confidence_score'] = null;
    }
    if (this.statSignificance != null) {
      json[r'stat_significance'] = this.statSignificance;
    } else {
      json[r'stat_significance'] = null;
    }
      json[r'workspace'] = this.workspace;
      json[r'smart_link'] = this.smartLink;
    return json;
  }

  /// Returns a new [ABExperiment] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ABExperiment? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "ABExperiment[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "ABExperiment[id]" has a null value in JSON.');
        assert(json.containsKey(r'variants'), 'Required key "ABExperiment[variants]" is missing from JSON.');
        assert(json[r'variants'] != null, 'Required key "ABExperiment[variants]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "ABExperiment[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "ABExperiment[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "ABExperiment[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "ABExperiment[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "ABExperiment[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "ABExperiment[name]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "ABExperiment[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "ABExperiment[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'smart_link'), 'Required key "ABExperiment[smart_link]" is missing from JSON.');
        assert(json[r'smart_link'] != null, 'Required key "ABExperiment[smart_link]" has a null value in JSON.');
        return true;
      }());

      return ABExperiment(
        id: mapValueOfType<int>(json, r'id')!,
        variants: ABVariant.listFromJson(json[r'variants']),
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
        name: mapValueOfType<String>(json, r'name')!,
        status: mapValueOfType<String>(json, r'status'),
        winnerVariant: mapValueOfType<String>(json, r'winner_variant'),
        confidenceScore: mapValueOfType<double>(json, r'confidence_score'),
        statSignificance: mapValueOfType<bool>(json, r'stat_significance'),
        workspace: mapValueOfType<int>(json, r'workspace')!,
        smartLink: mapValueOfType<int>(json, r'smart_link')!,
      );
    }
    return null;
  }

  static List<ABExperiment> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ABExperiment>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ABExperiment.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ABExperiment> mapFromJson(dynamic json) {
    final map = <String, ABExperiment>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ABExperiment.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ABExperiment-objects as value to a dart map
  static Map<String, List<ABExperiment>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ABExperiment>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ABExperiment.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'variants',
    'created_at',
    'updated_at',
    'name',
    'workspace',
    'smart_link',
  };
}

