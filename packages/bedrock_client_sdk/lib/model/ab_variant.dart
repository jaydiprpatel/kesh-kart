//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ABVariant {
  /// Returns a new [ABVariant] instance.
  ABVariant({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    required this.destinationUrl,
    this.weight,
    this.trafficCount,
    this.conversionCount,
    required this.experiment,
  });

  int id;

  DateTime createdAt;

  DateTime updatedAt;

  String name;

  String destinationUrl;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  double? weight;

  /// Minimum value: -9223372036854775808
  /// Maximum value: 9223372036854775807
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? trafficCount;

  /// Minimum value: -9223372036854775808
  /// Maximum value: 9223372036854775807
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? conversionCount;

  int experiment;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ABVariant &&
    other.id == id &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.name == name &&
    other.destinationUrl == destinationUrl &&
    other.weight == weight &&
    other.trafficCount == trafficCount &&
    other.conversionCount == conversionCount &&
    other.experiment == experiment;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (name.hashCode) +
    (destinationUrl.hashCode) +
    (weight == null ? 0 : weight!.hashCode) +
    (trafficCount == null ? 0 : trafficCount!.hashCode) +
    (conversionCount == null ? 0 : conversionCount!.hashCode) +
    (experiment.hashCode);

  @override
  String toString() => 'ABVariant[id=$id, createdAt=$createdAt, updatedAt=$updatedAt, name=$name, destinationUrl=$destinationUrl, weight=$weight, trafficCount=$trafficCount, conversionCount=$conversionCount, experiment=$experiment]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
      json[r'name'] = this.name;
      json[r'destination_url'] = this.destinationUrl;
    if (this.weight != null) {
      json[r'weight'] = this.weight;
    } else {
      json[r'weight'] = null;
    }
    if (this.trafficCount != null) {
      json[r'traffic_count'] = this.trafficCount;
    } else {
      json[r'traffic_count'] = null;
    }
    if (this.conversionCount != null) {
      json[r'conversion_count'] = this.conversionCount;
    } else {
      json[r'conversion_count'] = null;
    }
      json[r'experiment'] = this.experiment;
    return json;
  }

  /// Returns a new [ABVariant] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ABVariant? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "ABVariant[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "ABVariant[id]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "ABVariant[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "ABVariant[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "ABVariant[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "ABVariant[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "ABVariant[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "ABVariant[name]" has a null value in JSON.');
        assert(json.containsKey(r'destination_url'), 'Required key "ABVariant[destination_url]" is missing from JSON.');
        assert(json[r'destination_url'] != null, 'Required key "ABVariant[destination_url]" has a null value in JSON.');
        assert(json.containsKey(r'experiment'), 'Required key "ABVariant[experiment]" is missing from JSON.');
        assert(json[r'experiment'] != null, 'Required key "ABVariant[experiment]" has a null value in JSON.');
        return true;
      }());

      return ABVariant(
        id: mapValueOfType<int>(json, r'id')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
        name: mapValueOfType<String>(json, r'name')!,
        destinationUrl: mapValueOfType<String>(json, r'destination_url')!,
        weight: mapValueOfType<double>(json, r'weight'),
        trafficCount: mapValueOfType<int>(json, r'traffic_count'),
        conversionCount: mapValueOfType<int>(json, r'conversion_count'),
        experiment: mapValueOfType<int>(json, r'experiment')!,
      );
    }
    return null;
  }

  static List<ABVariant> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ABVariant>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ABVariant.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ABVariant> mapFromJson(dynamic json) {
    final map = <String, ABVariant>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ABVariant.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ABVariant-objects as value to a dart map
  static Map<String, List<ABVariant>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ABVariant>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ABVariant.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'created_at',
    'updated_at',
    'name',
    'destination_url',
    'experiment',
  };
}

