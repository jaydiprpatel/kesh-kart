//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WebhookEndpointRequest {
  /// Returns a new [WebhookEndpointRequest] instance.
  WebhookEndpointRequest({
    required this.workspace,
    required this.name,
    required this.url,
    this.events,
    this.status,
    this.retryPolicy,
  });

  int workspace;

  String name;

  String url;

  Object? events;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  WebhookEndpointStatusEnum? status;

  Object? retryPolicy;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WebhookEndpointRequest &&
    other.workspace == workspace &&
    other.name == name &&
    other.url == url &&
    other.events == events &&
    other.status == status &&
    other.retryPolicy == retryPolicy;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (workspace.hashCode) +
    (name.hashCode) +
    (url.hashCode) +
    (events == null ? 0 : events!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (retryPolicy == null ? 0 : retryPolicy!.hashCode);

  @override
  String toString() => 'WebhookEndpointRequest[workspace=$workspace, name=$name, url=$url, events=$events, status=$status, retryPolicy=$retryPolicy]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'workspace'] = this.workspace;
      json[r'name'] = this.name;
      json[r'url'] = this.url;
    if (this.events != null) {
      json[r'events'] = this.events;
    } else {
      json[r'events'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.retryPolicy != null) {
      json[r'retry_policy'] = this.retryPolicy;
    } else {
      json[r'retry_policy'] = null;
    }
    return json;
  }

  /// Returns a new [WebhookEndpointRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhookEndpointRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'workspace'), 'Required key "WebhookEndpointRequest[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "WebhookEndpointRequest[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "WebhookEndpointRequest[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "WebhookEndpointRequest[name]" has a null value in JSON.');
        assert(json.containsKey(r'url'), 'Required key "WebhookEndpointRequest[url]" is missing from JSON.');
        assert(json[r'url'] != null, 'Required key "WebhookEndpointRequest[url]" has a null value in JSON.');
        return true;
      }());

      return WebhookEndpointRequest(
        workspace: mapValueOfType<int>(json, r'workspace')!,
        name: mapValueOfType<String>(json, r'name')!,
        url: mapValueOfType<String>(json, r'url')!,
        events: mapValueOfType<Object>(json, r'events'),
        status: WebhookEndpointStatusEnum.fromJson(json[r'status']),
        retryPolicy: mapValueOfType<Object>(json, r'retry_policy'),
      );
    }
    return null;
  }

  static List<WebhookEndpointRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WebhookEndpointRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhookEndpointRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhookEndpointRequest> mapFromJson(dynamic json) {
    final map = <String, WebhookEndpointRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhookEndpointRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhookEndpointRequest-objects as value to a dart map
  static Map<String, List<WebhookEndpointRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WebhookEndpointRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhookEndpointRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'workspace',
    'name',
    'url',
  };
}

