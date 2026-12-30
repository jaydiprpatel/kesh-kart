//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class SmartLink {
  /// Returns a new [SmartLink] instance.
  SmartLink({
    required this.id,
    this.slug,
    this.title,
    required this.destinationUrl,
    this.status,
    this.expiresAt,
    this.metadata,
    required this.safetyStatus,
    required this.safetyCheckedAt,
    required this.threatTypes,
    required this.blockedReason,
    required this.blockedAt,
    required this.totalClicks,
    required this.lastClick,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? slug;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? title;

  String destinationUrl;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SmartLinkStatusEnum? status;

  DateTime? expiresAt;

  Object? metadata;

  SafetyStatusEnum safetyStatus;

  DateTime? safetyCheckedAt;

  Object? threatTypes;

  String blockedReason;

  DateTime? blockedAt;

  int totalClicks;

  DateTime lastClick;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is SmartLink &&
    other.id == id &&
    other.slug == slug &&
    other.title == title &&
    other.destinationUrl == destinationUrl &&
    other.status == status &&
    other.expiresAt == expiresAt &&
    other.metadata == metadata &&
    other.safetyStatus == safetyStatus &&
    other.safetyCheckedAt == safetyCheckedAt &&
    other.threatTypes == threatTypes &&
    other.blockedReason == blockedReason &&
    other.blockedAt == blockedAt &&
    other.totalClicks == totalClicks &&
    other.lastClick == lastClick &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (slug == null ? 0 : slug!.hashCode) +
    (title == null ? 0 : title!.hashCode) +
    (destinationUrl.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (metadata == null ? 0 : metadata!.hashCode) +
    (safetyStatus.hashCode) +
    (safetyCheckedAt == null ? 0 : safetyCheckedAt!.hashCode) +
    (threatTypes == null ? 0 : threatTypes!.hashCode) +
    (blockedReason.hashCode) +
    (blockedAt == null ? 0 : blockedAt!.hashCode) +
    (totalClicks.hashCode) +
    (lastClick.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'SmartLink[id=$id, slug=$slug, title=$title, destinationUrl=$destinationUrl, status=$status, expiresAt=$expiresAt, metadata=$metadata, safetyStatus=$safetyStatus, safetyCheckedAt=$safetyCheckedAt, threatTypes=$threatTypes, blockedReason=$blockedReason, blockedAt=$blockedAt, totalClicks=$totalClicks, lastClick=$lastClick, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
    if (this.slug != null) {
      json[r'slug'] = this.slug;
    } else {
      json[r'slug'] = null;
    }
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
      json[r'destination_url'] = this.destinationUrl;
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.expiresAt != null) {
      json[r'expires_at'] = this.expiresAt!.toUtc().toIso8601String();
    } else {
      json[r'expires_at'] = null;
    }
    if (this.metadata != null) {
      json[r'metadata'] = this.metadata;
    } else {
      json[r'metadata'] = null;
    }
      json[r'safety_status'] = this.safetyStatus;
    if (this.safetyCheckedAt != null) {
      json[r'safety_checked_at'] = this.safetyCheckedAt!.toUtc().toIso8601String();
    } else {
      json[r'safety_checked_at'] = null;
    }
    if (this.threatTypes != null) {
      json[r'threat_types'] = this.threatTypes;
    } else {
      json[r'threat_types'] = null;
    }
      json[r'blocked_reason'] = this.blockedReason;
    if (this.blockedAt != null) {
      json[r'blocked_at'] = this.blockedAt!.toUtc().toIso8601String();
    } else {
      json[r'blocked_at'] = null;
    }
      json[r'total_clicks'] = this.totalClicks;
      json[r'last_click'] = this.lastClick.toUtc().toIso8601String();
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [SmartLink] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static SmartLink? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "SmartLink[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "SmartLink[id]" has a null value in JSON.');
        assert(json.containsKey(r'destination_url'), 'Required key "SmartLink[destination_url]" is missing from JSON.');
        assert(json[r'destination_url'] != null, 'Required key "SmartLink[destination_url]" has a null value in JSON.');
        assert(json.containsKey(r'safety_status'), 'Required key "SmartLink[safety_status]" is missing from JSON.');
        assert(json[r'safety_status'] != null, 'Required key "SmartLink[safety_status]" has a null value in JSON.');
        assert(json.containsKey(r'safety_checked_at'), 'Required key "SmartLink[safety_checked_at]" is missing from JSON.');
        assert(json.containsKey(r'threat_types'), 'Required key "SmartLink[threat_types]" is missing from JSON.');
        assert(json.containsKey(r'blocked_reason'), 'Required key "SmartLink[blocked_reason]" is missing from JSON.');
        assert(json[r'blocked_reason'] != null, 'Required key "SmartLink[blocked_reason]" has a null value in JSON.');
        assert(json.containsKey(r'blocked_at'), 'Required key "SmartLink[blocked_at]" is missing from JSON.');
        assert(json.containsKey(r'total_clicks'), 'Required key "SmartLink[total_clicks]" is missing from JSON.');
        assert(json[r'total_clicks'] != null, 'Required key "SmartLink[total_clicks]" has a null value in JSON.');
        assert(json.containsKey(r'last_click'), 'Required key "SmartLink[last_click]" is missing from JSON.');
        assert(json[r'last_click'] != null, 'Required key "SmartLink[last_click]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "SmartLink[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "SmartLink[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "SmartLink[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "SmartLink[updated_at]" has a null value in JSON.');
        return true;
      }());

      return SmartLink(
        id: mapValueOfType<int>(json, r'id')!,
        slug: mapValueOfType<String>(json, r'slug'),
        title: mapValueOfType<String>(json, r'title'),
        destinationUrl: mapValueOfType<String>(json, r'destination_url')!,
        status: SmartLinkStatusEnum.fromJson(json[r'status']),
        expiresAt: mapDateTime(json, r'expires_at', r''),
        metadata: mapValueOfType<Object>(json, r'metadata'),
        safetyStatus: SafetyStatusEnum.fromJson(json[r'safety_status'])!,
        safetyCheckedAt: mapDateTime(json, r'safety_checked_at', r''),
        threatTypes: mapValueOfType<Object>(json, r'threat_types'),
        blockedReason: mapValueOfType<String>(json, r'blocked_reason')!,
        blockedAt: mapDateTime(json, r'blocked_at', r''),
        totalClicks: mapValueOfType<int>(json, r'total_clicks')!,
        lastClick: mapDateTime(json, r'last_click', r'')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
      );
    }
    return null;
  }

  static List<SmartLink> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SmartLink>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SmartLink.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, SmartLink> mapFromJson(dynamic json) {
    final map = <String, SmartLink>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = SmartLink.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of SmartLink-objects as value to a dart map
  static Map<String, List<SmartLink>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<SmartLink>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = SmartLink.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'destination_url',
    'safety_status',
    'safety_checked_at',
    'threat_types',
    'blocked_reason',
    'blocked_at',
    'total_clicks',
    'last_click',
    'created_at',
    'updated_at',
  };
}

