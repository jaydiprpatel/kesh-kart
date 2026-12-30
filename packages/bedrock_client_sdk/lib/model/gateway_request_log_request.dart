//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class GatewayRequestLogRequest {
  /// Returns a new [GatewayRequestLogRequest] instance.
  GatewayRequestLogRequest({
    required this.method,
    required this.path,
    this.version,
    this.requestHeaders,
    this.requestBody,
    required this.responseStatus,
    this.responseBody,
    this.latencyMs,
  });

  String method;

  String path;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? version;

  Object? requestHeaders;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? requestBody;

  /// Minimum value: -9223372036854775808
  /// Maximum value: 9223372036854775807
  int responseStatus;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? responseBody;

  /// Minimum value: -9223372036854775808
  /// Maximum value: 9223372036854775807
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? latencyMs;

  @override
  bool operator ==(Object other) => identical(this, other) || other is GatewayRequestLogRequest &&
    other.method == method &&
    other.path == path &&
    other.version == version &&
    other.requestHeaders == requestHeaders &&
    other.requestBody == requestBody &&
    other.responseStatus == responseStatus &&
    other.responseBody == responseBody &&
    other.latencyMs == latencyMs;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (method.hashCode) +
    (path.hashCode) +
    (version == null ? 0 : version!.hashCode) +
    (requestHeaders == null ? 0 : requestHeaders!.hashCode) +
    (requestBody == null ? 0 : requestBody!.hashCode) +
    (responseStatus.hashCode) +
    (responseBody == null ? 0 : responseBody!.hashCode) +
    (latencyMs == null ? 0 : latencyMs!.hashCode);

  @override
  String toString() => 'GatewayRequestLogRequest[method=$method, path=$path, version=$version, requestHeaders=$requestHeaders, requestBody=$requestBody, responseStatus=$responseStatus, responseBody=$responseBody, latencyMs=$latencyMs]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'method'] = this.method;
      json[r'path'] = this.path;
    if (this.version != null) {
      json[r'version'] = this.version;
    } else {
      json[r'version'] = null;
    }
    if (this.requestHeaders != null) {
      json[r'request_headers'] = this.requestHeaders;
    } else {
      json[r'request_headers'] = null;
    }
    if (this.requestBody != null) {
      json[r'request_body'] = this.requestBody;
    } else {
      json[r'request_body'] = null;
    }
      json[r'response_status'] = this.responseStatus;
    if (this.responseBody != null) {
      json[r'response_body'] = this.responseBody;
    } else {
      json[r'response_body'] = null;
    }
    if (this.latencyMs != null) {
      json[r'latency_ms'] = this.latencyMs;
    } else {
      json[r'latency_ms'] = null;
    }
    return json;
  }

  /// Returns a new [GatewayRequestLogRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static GatewayRequestLogRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'method'), 'Required key "GatewayRequestLogRequest[method]" is missing from JSON.');
        assert(json[r'method'] != null, 'Required key "GatewayRequestLogRequest[method]" has a null value in JSON.');
        assert(json.containsKey(r'path'), 'Required key "GatewayRequestLogRequest[path]" is missing from JSON.');
        assert(json[r'path'] != null, 'Required key "GatewayRequestLogRequest[path]" has a null value in JSON.');
        assert(json.containsKey(r'response_status'), 'Required key "GatewayRequestLogRequest[response_status]" is missing from JSON.');
        assert(json[r'response_status'] != null, 'Required key "GatewayRequestLogRequest[response_status]" has a null value in JSON.');
        return true;
      }());

      return GatewayRequestLogRequest(
        method: mapValueOfType<String>(json, r'method')!,
        path: mapValueOfType<String>(json, r'path')!,
        version: mapValueOfType<String>(json, r'version'),
        requestHeaders: mapValueOfType<Object>(json, r'request_headers'),
        requestBody: mapValueOfType<String>(json, r'request_body'),
        responseStatus: mapValueOfType<int>(json, r'response_status')!,
        responseBody: mapValueOfType<String>(json, r'response_body'),
        latencyMs: mapValueOfType<int>(json, r'latency_ms'),
      );
    }
    return null;
  }

  static List<GatewayRequestLogRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <GatewayRequestLogRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = GatewayRequestLogRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, GatewayRequestLogRequest> mapFromJson(dynamic json) {
    final map = <String, GatewayRequestLogRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = GatewayRequestLogRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of GatewayRequestLogRequest-objects as value to a dart map
  static Map<String, List<GatewayRequestLogRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<GatewayRequestLogRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = GatewayRequestLogRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'method',
    'path',
    'response_status',
  };
}

