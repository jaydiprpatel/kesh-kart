//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WebhookLog {
  /// Returns a new [WebhookLog] instance.
  WebhookLog({
    required this.id,
    required this.workspace,
    required this.endpoint,
    required this.endpointName,
    required this.eventType,
    required this.payload,
    required this.requestHeaders,
    required this.responseHeaders,
    required this.responseBody,
    required this.statusCode,
    required this.latencyMs,
    required this.attempts,
    required this.deliveryStatus,
    required this.errorMessage,
    required this.createdAt,
  });

  int id;

  int workspace;

  int endpoint;

  String endpointName;

  String eventType;

  Object? payload;

  Object? requestHeaders;

  Object? responseHeaders;

  String responseBody;

  int? statusCode;

  int latencyMs;

  int attempts;

  DeliveryStatusEnum deliveryStatus;

  String errorMessage;

  DateTime createdAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WebhookLog &&
    other.id == id &&
    other.workspace == workspace &&
    other.endpoint == endpoint &&
    other.endpointName == endpointName &&
    other.eventType == eventType &&
    other.payload == payload &&
    other.requestHeaders == requestHeaders &&
    other.responseHeaders == responseHeaders &&
    other.responseBody == responseBody &&
    other.statusCode == statusCode &&
    other.latencyMs == latencyMs &&
    other.attempts == attempts &&
    other.deliveryStatus == deliveryStatus &&
    other.errorMessage == errorMessage &&
    other.createdAt == createdAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (workspace.hashCode) +
    (endpoint.hashCode) +
    (endpointName.hashCode) +
    (eventType.hashCode) +
    (payload == null ? 0 : payload!.hashCode) +
    (requestHeaders == null ? 0 : requestHeaders!.hashCode) +
    (responseHeaders == null ? 0 : responseHeaders!.hashCode) +
    (responseBody.hashCode) +
    (statusCode == null ? 0 : statusCode!.hashCode) +
    (latencyMs.hashCode) +
    (attempts.hashCode) +
    (deliveryStatus.hashCode) +
    (errorMessage.hashCode) +
    (createdAt.hashCode);

  @override
  String toString() => 'WebhookLog[id=$id, workspace=$workspace, endpoint=$endpoint, endpointName=$endpointName, eventType=$eventType, payload=$payload, requestHeaders=$requestHeaders, responseHeaders=$responseHeaders, responseBody=$responseBody, statusCode=$statusCode, latencyMs=$latencyMs, attempts=$attempts, deliveryStatus=$deliveryStatus, errorMessage=$errorMessage, createdAt=$createdAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'workspace'] = this.workspace;
      json[r'endpoint'] = this.endpoint;
      json[r'endpoint_name'] = this.endpointName;
      json[r'event_type'] = this.eventType;
    if (this.payload != null) {
      json[r'payload'] = this.payload;
    } else {
      json[r'payload'] = null;
    }
    if (this.requestHeaders != null) {
      json[r'request_headers'] = this.requestHeaders;
    } else {
      json[r'request_headers'] = null;
    }
    if (this.responseHeaders != null) {
      json[r'response_headers'] = this.responseHeaders;
    } else {
      json[r'response_headers'] = null;
    }
      json[r'response_body'] = this.responseBody;
    if (this.statusCode != null) {
      json[r'status_code'] = this.statusCode;
    } else {
      json[r'status_code'] = null;
    }
      json[r'latency_ms'] = this.latencyMs;
      json[r'attempts'] = this.attempts;
      json[r'delivery_status'] = this.deliveryStatus;
      json[r'error_message'] = this.errorMessage;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [WebhookLog] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhookLog? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "WebhookLog[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "WebhookLog[id]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "WebhookLog[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "WebhookLog[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'endpoint'), 'Required key "WebhookLog[endpoint]" is missing from JSON.');
        assert(json[r'endpoint'] != null, 'Required key "WebhookLog[endpoint]" has a null value in JSON.');
        assert(json.containsKey(r'endpoint_name'), 'Required key "WebhookLog[endpoint_name]" is missing from JSON.');
        assert(json[r'endpoint_name'] != null, 'Required key "WebhookLog[endpoint_name]" has a null value in JSON.');
        assert(json.containsKey(r'event_type'), 'Required key "WebhookLog[event_type]" is missing from JSON.');
        assert(json[r'event_type'] != null, 'Required key "WebhookLog[event_type]" has a null value in JSON.');
        assert(json.containsKey(r'payload'), 'Required key "WebhookLog[payload]" is missing from JSON.');
        assert(json.containsKey(r'request_headers'), 'Required key "WebhookLog[request_headers]" is missing from JSON.');
        assert(json.containsKey(r'response_headers'), 'Required key "WebhookLog[response_headers]" is missing from JSON.');
        assert(json.containsKey(r'response_body'), 'Required key "WebhookLog[response_body]" is missing from JSON.');
        assert(json[r'response_body'] != null, 'Required key "WebhookLog[response_body]" has a null value in JSON.');
        assert(json.containsKey(r'status_code'), 'Required key "WebhookLog[status_code]" is missing from JSON.');
        assert(json.containsKey(r'latency_ms'), 'Required key "WebhookLog[latency_ms]" is missing from JSON.');
        assert(json[r'latency_ms'] != null, 'Required key "WebhookLog[latency_ms]" has a null value in JSON.');
        assert(json.containsKey(r'attempts'), 'Required key "WebhookLog[attempts]" is missing from JSON.');
        assert(json[r'attempts'] != null, 'Required key "WebhookLog[attempts]" has a null value in JSON.');
        assert(json.containsKey(r'delivery_status'), 'Required key "WebhookLog[delivery_status]" is missing from JSON.');
        assert(json[r'delivery_status'] != null, 'Required key "WebhookLog[delivery_status]" has a null value in JSON.');
        assert(json.containsKey(r'error_message'), 'Required key "WebhookLog[error_message]" is missing from JSON.');
        assert(json[r'error_message'] != null, 'Required key "WebhookLog[error_message]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "WebhookLog[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "WebhookLog[created_at]" has a null value in JSON.');
        return true;
      }());

      return WebhookLog(
        id: mapValueOfType<int>(json, r'id')!,
        workspace: mapValueOfType<int>(json, r'workspace')!,
        endpoint: mapValueOfType<int>(json, r'endpoint')!,
        endpointName: mapValueOfType<String>(json, r'endpoint_name')!,
        eventType: mapValueOfType<String>(json, r'event_type')!,
        payload: mapValueOfType<Object>(json, r'payload'),
        requestHeaders: mapValueOfType<Object>(json, r'request_headers'),
        responseHeaders: mapValueOfType<Object>(json, r'response_headers'),
        responseBody: mapValueOfType<String>(json, r'response_body')!,
        statusCode: mapValueOfType<int>(json, r'status_code'),
        latencyMs: mapValueOfType<int>(json, r'latency_ms')!,
        attempts: mapValueOfType<int>(json, r'attempts')!,
        deliveryStatus: DeliveryStatusEnum.fromJson(json[r'delivery_status'])!,
        errorMessage: mapValueOfType<String>(json, r'error_message')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
      );
    }
    return null;
  }

  static List<WebhookLog> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WebhookLog>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhookLog.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhookLog> mapFromJson(dynamic json) {
    final map = <String, WebhookLog>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhookLog.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhookLog-objects as value to a dart map
  static Map<String, List<WebhookLog>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WebhookLog>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhookLog.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'workspace',
    'endpoint',
    'endpoint_name',
    'event_type',
    'payload',
    'request_headers',
    'response_headers',
    'response_body',
    'status_code',
    'latency_ms',
    'attempts',
    'delivery_status',
    'error_message',
    'created_at',
  };
}

