//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class WebhookEndpoint {
  /// Returns a new [WebhookEndpoint] instance.
  WebhookEndpoint({
    required this.id,
    required this.workspace,
    required this.name,
    required this.url,
    required this.secret,
    this.events,
    this.status,
    this.retryPolicy,
    required this.lastDelivery,
    required this.failureCount,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;

  int workspace;

  String name;

  String url;

  String secret;

  Object? events;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  WebhookEndpointStatusEnum? status;

  Object? retryPolicy;

  DateTime? lastDelivery;

  int failureCount;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is WebhookEndpoint &&
    other.id == id &&
    other.workspace == workspace &&
    other.name == name &&
    other.url == url &&
    other.secret == secret &&
    other.events == events &&
    other.status == status &&
    other.retryPolicy == retryPolicy &&
    other.lastDelivery == lastDelivery &&
    other.failureCount == failureCount &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (workspace.hashCode) +
    (name.hashCode) +
    (url.hashCode) +
    (secret.hashCode) +
    (events == null ? 0 : events!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (retryPolicy == null ? 0 : retryPolicy!.hashCode) +
    (lastDelivery == null ? 0 : lastDelivery!.hashCode) +
    (failureCount.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'WebhookEndpoint[id=$id, workspace=$workspace, name=$name, url=$url, secret=$secret, events=$events, status=$status, retryPolicy=$retryPolicy, lastDelivery=$lastDelivery, failureCount=$failureCount, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'workspace'] = this.workspace;
      json[r'name'] = this.name;
      json[r'url'] = this.url;
      json[r'secret'] = this.secret;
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
    if (this.lastDelivery != null) {
      json[r'last_delivery'] = this.lastDelivery!.toUtc().toIso8601String();
    } else {
      json[r'last_delivery'] = null;
    }
      json[r'failure_count'] = this.failureCount;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [WebhookEndpoint] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static WebhookEndpoint? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "WebhookEndpoint[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "WebhookEndpoint[id]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "WebhookEndpoint[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "WebhookEndpoint[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'name'), 'Required key "WebhookEndpoint[name]" is missing from JSON.');
        assert(json[r'name'] != null, 'Required key "WebhookEndpoint[name]" has a null value in JSON.');
        assert(json.containsKey(r'url'), 'Required key "WebhookEndpoint[url]" is missing from JSON.');
        assert(json[r'url'] != null, 'Required key "WebhookEndpoint[url]" has a null value in JSON.');
        assert(json.containsKey(r'secret'), 'Required key "WebhookEndpoint[secret]" is missing from JSON.');
        assert(json[r'secret'] != null, 'Required key "WebhookEndpoint[secret]" has a null value in JSON.');
        assert(json.containsKey(r'last_delivery'), 'Required key "WebhookEndpoint[last_delivery]" is missing from JSON.');
        assert(json.containsKey(r'failure_count'), 'Required key "WebhookEndpoint[failure_count]" is missing from JSON.');
        assert(json[r'failure_count'] != null, 'Required key "WebhookEndpoint[failure_count]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "WebhookEndpoint[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "WebhookEndpoint[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "WebhookEndpoint[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "WebhookEndpoint[updated_at]" has a null value in JSON.');
        return true;
      }());

      return WebhookEndpoint(
        id: mapValueOfType<int>(json, r'id')!,
        workspace: mapValueOfType<int>(json, r'workspace')!,
        name: mapValueOfType<String>(json, r'name')!,
        url: mapValueOfType<String>(json, r'url')!,
        secret: mapValueOfType<String>(json, r'secret')!,
        events: mapValueOfType<Object>(json, r'events'),
        status: WebhookEndpointStatusEnum.fromJson(json[r'status']),
        retryPolicy: mapValueOfType<Object>(json, r'retry_policy'),
        lastDelivery: mapDateTime(json, r'last_delivery', r''),
        failureCount: mapValueOfType<int>(json, r'failure_count')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
      );
    }
    return null;
  }

  static List<WebhookEndpoint> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <WebhookEndpoint>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = WebhookEndpoint.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, WebhookEndpoint> mapFromJson(dynamic json) {
    final map = <String, WebhookEndpoint>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = WebhookEndpoint.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of WebhookEndpoint-objects as value to a dart map
  static Map<String, List<WebhookEndpoint>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<WebhookEndpoint>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = WebhookEndpoint.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'workspace',
    'name',
    'url',
    'secret',
    'last_delivery',
    'failure_count',
    'created_at',
    'updated_at',
  };
}

