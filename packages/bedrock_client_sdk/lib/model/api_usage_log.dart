//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class APIUsageLog {
  /// Returns a new [APIUsageLog] instance.
  APIUsageLog({
    required this.id,
    required this.workspace,
    required this.apiKey,
    this.apiKeyPrefix = '',
    required this.requestId,
    required this.endpoint,
    required this.method,
    required this.statusCode,
    required this.latencyMs,
    required this.bandwidthBytes,
    required this.rateLimitExceeded,
    required this.requestHeaders,
    required this.requestBody,
    required this.responseHeaders,
    required this.responseBody,
    required this.createdAt,
  });

  int id;

  int workspace;

  int? apiKey;

  String apiKeyPrefix;

  String requestId;

  String endpoint;

  String method;

  int statusCode;

  int latencyMs;

  int bandwidthBytes;

  bool rateLimitExceeded;

  Object? requestHeaders;

  String requestBody;

  Object? responseHeaders;

  String responseBody;

  DateTime createdAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is APIUsageLog &&
    other.id == id &&
    other.workspace == workspace &&
    other.apiKey == apiKey &&
    other.apiKeyPrefix == apiKeyPrefix &&
    other.requestId == requestId &&
    other.endpoint == endpoint &&
    other.method == method &&
    other.statusCode == statusCode &&
    other.latencyMs == latencyMs &&
    other.bandwidthBytes == bandwidthBytes &&
    other.rateLimitExceeded == rateLimitExceeded &&
    other.requestHeaders == requestHeaders &&
    other.requestBody == requestBody &&
    other.responseHeaders == responseHeaders &&
    other.responseBody == responseBody &&
    other.createdAt == createdAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (workspace.hashCode) +
    (apiKey == null ? 0 : apiKey!.hashCode) +
    (apiKeyPrefix.hashCode) +
    (requestId.hashCode) +
    (endpoint.hashCode) +
    (method.hashCode) +
    (statusCode.hashCode) +
    (latencyMs.hashCode) +
    (bandwidthBytes.hashCode) +
    (rateLimitExceeded.hashCode) +
    (requestHeaders == null ? 0 : requestHeaders!.hashCode) +
    (requestBody.hashCode) +
    (responseHeaders == null ? 0 : responseHeaders!.hashCode) +
    (responseBody.hashCode) +
    (createdAt.hashCode);

  @override
  String toString() => 'APIUsageLog[id=$id, workspace=$workspace, apiKey=$apiKey, apiKeyPrefix=$apiKeyPrefix, requestId=$requestId, endpoint=$endpoint, method=$method, statusCode=$statusCode, latencyMs=$latencyMs, bandwidthBytes=$bandwidthBytes, rateLimitExceeded=$rateLimitExceeded, requestHeaders=$requestHeaders, requestBody=$requestBody, responseHeaders=$responseHeaders, responseBody=$responseBody, createdAt=$createdAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'workspace'] = this.workspace;
    if (this.apiKey != null) {
      json[r'api_key'] = this.apiKey;
    } else {
      json[r'api_key'] = null;
    }
      json[r'api_key_prefix'] = this.apiKeyPrefix;
      json[r'request_id'] = this.requestId;
      json[r'endpoint'] = this.endpoint;
      json[r'method'] = this.method;
      json[r'status_code'] = this.statusCode;
      json[r'latency_ms'] = this.latencyMs;
      json[r'bandwidth_bytes'] = this.bandwidthBytes;
      json[r'rate_limit_exceeded'] = this.rateLimitExceeded;
    if (this.requestHeaders != null) {
      json[r'request_headers'] = this.requestHeaders;
    } else {
      json[r'request_headers'] = null;
    }
      json[r'request_body'] = this.requestBody;
    if (this.responseHeaders != null) {
      json[r'response_headers'] = this.responseHeaders;
    } else {
      json[r'response_headers'] = null;
    }
      json[r'response_body'] = this.responseBody;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [APIUsageLog] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static APIUsageLog? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "APIUsageLog[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "APIUsageLog[id]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "APIUsageLog[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "APIUsageLog[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'api_key'), 'Required key "APIUsageLog[api_key]" is missing from JSON.');
        assert(json.containsKey(r'api_key_prefix'), 'Required key "APIUsageLog[api_key_prefix]" is missing from JSON.');
        assert(json[r'api_key_prefix'] != null, 'Required key "APIUsageLog[api_key_prefix]" has a null value in JSON.');
        assert(json.containsKey(r'request_id'), 'Required key "APIUsageLog[request_id]" is missing from JSON.');
        assert(json[r'request_id'] != null, 'Required key "APIUsageLog[request_id]" has a null value in JSON.');
        assert(json.containsKey(r'endpoint'), 'Required key "APIUsageLog[endpoint]" is missing from JSON.');
        assert(json[r'endpoint'] != null, 'Required key "APIUsageLog[endpoint]" has a null value in JSON.');
        assert(json.containsKey(r'method'), 'Required key "APIUsageLog[method]" is missing from JSON.');
        assert(json[r'method'] != null, 'Required key "APIUsageLog[method]" has a null value in JSON.');
        assert(json.containsKey(r'status_code'), 'Required key "APIUsageLog[status_code]" is missing from JSON.');
        assert(json[r'status_code'] != null, 'Required key "APIUsageLog[status_code]" has a null value in JSON.');
        assert(json.containsKey(r'latency_ms'), 'Required key "APIUsageLog[latency_ms]" is missing from JSON.');
        assert(json[r'latency_ms'] != null, 'Required key "APIUsageLog[latency_ms]" has a null value in JSON.');
        assert(json.containsKey(r'bandwidth_bytes'), 'Required key "APIUsageLog[bandwidth_bytes]" is missing from JSON.');
        assert(json[r'bandwidth_bytes'] != null, 'Required key "APIUsageLog[bandwidth_bytes]" has a null value in JSON.');
        assert(json.containsKey(r'rate_limit_exceeded'), 'Required key "APIUsageLog[rate_limit_exceeded]" is missing from JSON.');
        assert(json[r'rate_limit_exceeded'] != null, 'Required key "APIUsageLog[rate_limit_exceeded]" has a null value in JSON.');
        assert(json.containsKey(r'request_headers'), 'Required key "APIUsageLog[request_headers]" is missing from JSON.');
        assert(json.containsKey(r'request_body'), 'Required key "APIUsageLog[request_body]" is missing from JSON.');
        assert(json[r'request_body'] != null, 'Required key "APIUsageLog[request_body]" has a null value in JSON.');
        assert(json.containsKey(r'response_headers'), 'Required key "APIUsageLog[response_headers]" is missing from JSON.');
        assert(json.containsKey(r'response_body'), 'Required key "APIUsageLog[response_body]" is missing from JSON.');
        assert(json[r'response_body'] != null, 'Required key "APIUsageLog[response_body]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "APIUsageLog[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "APIUsageLog[created_at]" has a null value in JSON.');
        return true;
      }());

      return APIUsageLog(
        id: mapValueOfType<int>(json, r'id')!,
        workspace: mapValueOfType<int>(json, r'workspace')!,
        apiKey: mapValueOfType<int>(json, r'api_key'),
        apiKeyPrefix: mapValueOfType<String>(json, r'api_key_prefix')!,
        requestId: mapValueOfType<String>(json, r'request_id')!,
        endpoint: mapValueOfType<String>(json, r'endpoint')!,
        method: mapValueOfType<String>(json, r'method')!,
        statusCode: mapValueOfType<int>(json, r'status_code')!,
        latencyMs: mapValueOfType<int>(json, r'latency_ms')!,
        bandwidthBytes: mapValueOfType<int>(json, r'bandwidth_bytes')!,
        rateLimitExceeded: mapValueOfType<bool>(json, r'rate_limit_exceeded')!,
        requestHeaders: mapValueOfType<Object>(json, r'request_headers'),
        requestBody: mapValueOfType<String>(json, r'request_body')!,
        responseHeaders: mapValueOfType<Object>(json, r'response_headers'),
        responseBody: mapValueOfType<String>(json, r'response_body')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
      );
    }
    return null;
  }

  static List<APIUsageLog> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <APIUsageLog>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = APIUsageLog.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, APIUsageLog> mapFromJson(dynamic json) {
    final map = <String, APIUsageLog>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = APIUsageLog.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of APIUsageLog-objects as value to a dart map
  static Map<String, List<APIUsageLog>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<APIUsageLog>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = APIUsageLog.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'workspace',
    'api_key',
    'api_key_prefix',
    'request_id',
    'endpoint',
    'method',
    'status_code',
    'latency_ms',
    'bandwidth_bytes',
    'rate_limit_exceeded',
    'request_headers',
    'request_body',
    'response_headers',
    'response_body',
    'created_at',
  };
}

