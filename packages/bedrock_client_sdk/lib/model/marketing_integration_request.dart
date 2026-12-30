//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class MarketingIntegrationRequest {
  /// Returns a new [MarketingIntegrationRequest] instance.
  MarketingIntegrationRequest({
    this.ga4MeasurementId,
    this.gtmContainerId,
    this.metaPixelId,
    this.linkedinInsightId,
    this.clarityProjectId,
    required this.workspace,
  });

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
  bool operator ==(Object other) => identical(this, other) || other is MarketingIntegrationRequest &&
    other.ga4MeasurementId == ga4MeasurementId &&
    other.gtmContainerId == gtmContainerId &&
    other.metaPixelId == metaPixelId &&
    other.linkedinInsightId == linkedinInsightId &&
    other.clarityProjectId == clarityProjectId &&
    other.workspace == workspace;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (ga4MeasurementId == null ? 0 : ga4MeasurementId!.hashCode) +
    (gtmContainerId == null ? 0 : gtmContainerId!.hashCode) +
    (metaPixelId == null ? 0 : metaPixelId!.hashCode) +
    (linkedinInsightId == null ? 0 : linkedinInsightId!.hashCode) +
    (clarityProjectId == null ? 0 : clarityProjectId!.hashCode) +
    (workspace.hashCode);

  @override
  String toString() => 'MarketingIntegrationRequest[ga4MeasurementId=$ga4MeasurementId, gtmContainerId=$gtmContainerId, metaPixelId=$metaPixelId, linkedinInsightId=$linkedinInsightId, clarityProjectId=$clarityProjectId, workspace=$workspace]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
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

  /// Returns a new [MarketingIntegrationRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static MarketingIntegrationRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'workspace'), 'Required key "MarketingIntegrationRequest[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "MarketingIntegrationRequest[workspace]" has a null value in JSON.');
        return true;
      }());

      return MarketingIntegrationRequest(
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

  static List<MarketingIntegrationRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <MarketingIntegrationRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = MarketingIntegrationRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, MarketingIntegrationRequest> mapFromJson(dynamic json) {
    final map = <String, MarketingIntegrationRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = MarketingIntegrationRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of MarketingIntegrationRequest-objects as value to a dart map
  static Map<String, List<MarketingIntegrationRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<MarketingIntegrationRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = MarketingIntegrationRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'workspace',
  };
}

