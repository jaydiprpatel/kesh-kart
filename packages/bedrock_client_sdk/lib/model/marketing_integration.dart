//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class MarketingIntegration {
  /// Returns a new [MarketingIntegration] instance.
  MarketingIntegration({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.ga4MeasurementId,
    this.gtmContainerId,
    this.metaPixelId,
    this.linkedinInsightId,
    this.clarityProjectId,
    required this.workspace,
  });

  int id;

  DateTime createdAt;

  DateTime updatedAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? ga4MeasurementId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? gtmContainerId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? metaPixelId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? linkedinInsightId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? clarityProjectId;

  int workspace;

  @override
  bool operator ==(Object other) => identical(this, other) || other is MarketingIntegration &&
    other.id == id &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.ga4MeasurementId == ga4MeasurementId &&
    other.gtmContainerId == gtmContainerId &&
    other.metaPixelId == metaPixelId &&
    other.linkedinInsightId == linkedinInsightId &&
    other.clarityProjectId == clarityProjectId &&
    other.workspace == workspace;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (ga4MeasurementId == null ? 0 : ga4MeasurementId!.hashCode) +
    (gtmContainerId == null ? 0 : gtmContainerId!.hashCode) +
    (metaPixelId == null ? 0 : metaPixelId!.hashCode) +
    (linkedinInsightId == null ? 0 : linkedinInsightId!.hashCode) +
    (clarityProjectId == null ? 0 : clarityProjectId!.hashCode) +
    (workspace.hashCode);

  @override
  String toString() => 'MarketingIntegration[id=$id, createdAt=$createdAt, updatedAt=$updatedAt, ga4MeasurementId=$ga4MeasurementId, gtmContainerId=$gtmContainerId, metaPixelId=$metaPixelId, linkedinInsightId=$linkedinInsightId, clarityProjectId=$clarityProjectId, workspace=$workspace]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
    if (this.ga4MeasurementId != null) {
      json[r'ga4_measurement_id'] = this.ga4MeasurementId;
    } else {
      json[r'ga4_measurement_id'] = null;
    }
    if (this.gtmContainerId != null) {
      json[r'gtm_container_id'] = this.gtmContainerId;
    } else {
      json[r'gtm_container_id'] = null;
    }
    if (this.metaPixelId != null) {
      json[r'meta_pixel_id'] = this.metaPixelId;
    } else {
      json[r'meta_pixel_id'] = null;
    }
    if (this.linkedinInsightId != null) {
      json[r'linkedin_insight_id'] = this.linkedinInsightId;
    } else {
      json[r'linkedin_insight_id'] = null;
    }
    if (this.clarityProjectId != null) {
      json[r'clarity_project_id'] = this.clarityProjectId;
    } else {
      json[r'clarity_project_id'] = null;
    }
      json[r'workspace'] = this.workspace;
    return json;
  }

  /// Returns a new [MarketingIntegration] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MarketingIntegration? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "MarketingIntegration[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "MarketingIntegration[id]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "MarketingIntegration[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "MarketingIntegration[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "MarketingIntegration[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "MarketingIntegration[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "MarketingIntegration[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "MarketingIntegration[workspace]" has a null value in JSON.');
        return true;
      }());

      return MarketingIntegration(
        id: mapValueOfType<int>(json, r'id')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
        ga4MeasurementId: mapValueOfType<String>(json, r'ga4_measurement_id'),
        gtmContainerId: mapValueOfType<String>(json, r'gtm_container_id'),
        metaPixelId: mapValueOfType<String>(json, r'meta_pixel_id'),
        linkedinInsightId: mapValueOfType<String>(json, r'linkedin_insight_id'),
        clarityProjectId: mapValueOfType<String>(json, r'clarity_project_id'),
        workspace: mapValueOfType<int>(json, r'workspace')!,
      );
    }
    return null;
  }

  static List<MarketingIntegration> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <MarketingIntegration>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MarketingIntegration.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MarketingIntegration> mapFromJson(dynamic json) {
    final map = <String, MarketingIntegration>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MarketingIntegration.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MarketingIntegration-objects as value to a dart map
  static Map<String, List<MarketingIntegration>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<MarketingIntegration>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MarketingIntegration.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'created_at',
    'updated_at',
    'workspace',
  };
}

