//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class CustomDomain {
  /// Returns a new [CustomDomain] instance.
  CustomDomain({
    required this.id,
    required this.workspace,
    required this.hostname,
    required this.status,
    this.verificationMethod,
    required this.sslStatus,
    required this.provider,
    required this.isPrimary,
    required this.verifiedAt,
    required this.lastChecked,
    required this.dnsTarget,
    required this.verificationToken,
    required this.responseTime,
    required this.certificateExpiry,
    required this.errorMessage,
    required this.createdAt,
    required this.updatedAt,
  });

  int id;

  int workspace;

  String hostname;

  CustomDomainStatusEnum status;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  VerificationMethodEnum? verificationMethod;

  SslStatusEnum sslStatus;

  String provider;

  bool isPrimary;

  DateTime? verifiedAt;

  DateTime? lastChecked;

  String dnsTarget;

  String verificationToken;

  int responseTime;

  DateTime? certificateExpiry;

  String errorMessage;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is CustomDomain &&
    other.id == id &&
    other.workspace == workspace &&
    other.hostname == hostname &&
    other.status == status &&
    other.verificationMethod == verificationMethod &&
    other.sslStatus == sslStatus &&
    other.provider == provider &&
    other.isPrimary == isPrimary &&
    other.verifiedAt == verifiedAt &&
    other.lastChecked == lastChecked &&
    other.dnsTarget == dnsTarget &&
    other.verificationToken == verificationToken &&
    other.responseTime == responseTime &&
    other.certificateExpiry == certificateExpiry &&
    other.errorMessage == errorMessage &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (workspace.hashCode) +
    (hostname.hashCode) +
    (status.hashCode) +
    (verificationMethod == null ? 0 : verificationMethod!.hashCode) +
    (sslStatus.hashCode) +
    (provider.hashCode) +
    (isPrimary.hashCode) +
    (verifiedAt == null ? 0 : verifiedAt!.hashCode) +
    (lastChecked == null ? 0 : lastChecked!.hashCode) +
    (dnsTarget.hashCode) +
    (verificationToken.hashCode) +
    (responseTime.hashCode) +
    (certificateExpiry == null ? 0 : certificateExpiry!.hashCode) +
    (errorMessage.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode);

  @override
  String toString() => 'CustomDomain[id=$id, workspace=$workspace, hostname=$hostname, status=$status, verificationMethod=$verificationMethod, sslStatus=$sslStatus, provider=$provider, isPrimary=$isPrimary, verifiedAt=$verifiedAt, lastChecked=$lastChecked, dnsTarget=$dnsTarget, verificationToken=$verificationToken, responseTime=$responseTime, certificateExpiry=$certificateExpiry, errorMessage=$errorMessage, createdAt=$createdAt, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'workspace'] = this.workspace;
      json[r'hostname'] = this.hostname;
      json[r'status'] = this.status;
    if (this.verificationMethod != null) {
      json[r'verification_method'] = this.verificationMethod;
    } else {
      json[r'verification_method'] = null;
    }
      json[r'ssl_status'] = this.sslStatus;
      json[r'provider'] = this.provider;
      json[r'is_primary'] = this.isPrimary;
    if (this.verifiedAt != null) {
      json[r'verified_at'] = this.verifiedAt!.toUtc().toIso8601String();
    } else {
      json[r'verified_at'] = null;
    }
    if (this.lastChecked != null) {
      json[r'last_checked'] = this.lastChecked!.toUtc().toIso8601String();
    } else {
      json[r'last_checked'] = null;
    }
      json[r'dns_target'] = this.dnsTarget;
      json[r'verification_token'] = this.verificationToken;
      json[r'response_time'] = this.responseTime;
    if (this.certificateExpiry != null) {
      json[r'certificate_expiry'] = this.certificateExpiry!.toUtc().toIso8601String();
    } else {
      json[r'certificate_expiry'] = null;
    }
      json[r'error_message'] = this.errorMessage;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
    return json;
  }

  /// Returns a new [CustomDomain] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static CustomDomain? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "CustomDomain[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "CustomDomain[id]" has a null value in JSON.');
        assert(json.containsKey(r'workspace'), 'Required key "CustomDomain[workspace]" is missing from JSON.');
        assert(json[r'workspace'] != null, 'Required key "CustomDomain[workspace]" has a null value in JSON.');
        assert(json.containsKey(r'hostname'), 'Required key "CustomDomain[hostname]" is missing from JSON.');
        assert(json[r'hostname'] != null, 'Required key "CustomDomain[hostname]" has a null value in JSON.');
        assert(json.containsKey(r'status'), 'Required key "CustomDomain[status]" is missing from JSON.');
        assert(json[r'status'] != null, 'Required key "CustomDomain[status]" has a null value in JSON.');
        assert(json.containsKey(r'ssl_status'), 'Required key "CustomDomain[ssl_status]" is missing from JSON.');
        assert(json[r'ssl_status'] != null, 'Required key "CustomDomain[ssl_status]" has a null value in JSON.');
        assert(json.containsKey(r'provider'), 'Required key "CustomDomain[provider]" is missing from JSON.');
        assert(json[r'provider'] != null, 'Required key "CustomDomain[provider]" has a null value in JSON.');
        assert(json.containsKey(r'is_primary'), 'Required key "CustomDomain[is_primary]" is missing from JSON.');
        assert(json[r'is_primary'] != null, 'Required key "CustomDomain[is_primary]" has a null value in JSON.');
        assert(json.containsKey(r'verified_at'), 'Required key "CustomDomain[verified_at]" is missing from JSON.');
        assert(json.containsKey(r'last_checked'), 'Required key "CustomDomain[last_checked]" is missing from JSON.');
        assert(json.containsKey(r'dns_target'), 'Required key "CustomDomain[dns_target]" is missing from JSON.');
        assert(json[r'dns_target'] != null, 'Required key "CustomDomain[dns_target]" has a null value in JSON.');
        assert(json.containsKey(r'verification_token'), 'Required key "CustomDomain[verification_token]" is missing from JSON.');
        assert(json[r'verification_token'] != null, 'Required key "CustomDomain[verification_token]" has a null value in JSON.');
        assert(json.containsKey(r'response_time'), 'Required key "CustomDomain[response_time]" is missing from JSON.');
        assert(json[r'response_time'] != null, 'Required key "CustomDomain[response_time]" has a null value in JSON.');
        assert(json.containsKey(r'certificate_expiry'), 'Required key "CustomDomain[certificate_expiry]" is missing from JSON.');
        assert(json.containsKey(r'error_message'), 'Required key "CustomDomain[error_message]" is missing from JSON.');
        assert(json[r'error_message'] != null, 'Required key "CustomDomain[error_message]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "CustomDomain[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "CustomDomain[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "CustomDomain[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "CustomDomain[updated_at]" has a null value in JSON.');
        return true;
      }());

      return CustomDomain(
        id: mapValueOfType<int>(json, r'id')!,
        workspace: mapValueOfType<int>(json, r'workspace')!,
        hostname: mapValueOfType<String>(json, r'hostname')!,
        status: CustomDomainStatusEnum.fromJson(json[r'status'])!,
        verificationMethod: VerificationMethodEnum.fromJson(json[r'verification_method']),
        sslStatus: SslStatusEnum.fromJson(json[r'ssl_status'])!,
        provider: mapValueOfType<String>(json, r'provider')!,
        isPrimary: mapValueOfType<bool>(json, r'is_primary')!,
        verifiedAt: mapDateTime(json, r'verified_at', r''),
        lastChecked: mapDateTime(json, r'last_checked', r''),
        dnsTarget: mapValueOfType<String>(json, r'dns_target')!,
        verificationToken: mapValueOfType<String>(json, r'verification_token')!,
        responseTime: mapValueOfType<int>(json, r'response_time')!,
        certificateExpiry: mapDateTime(json, r'certificate_expiry', r''),
        errorMessage: mapValueOfType<String>(json, r'error_message')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
      );
    }
    return null;
  }

  static List<CustomDomain> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <CustomDomain>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CustomDomain.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, CustomDomain> mapFromJson(dynamic json) {
    final map = <String, CustomDomain>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = CustomDomain.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of CustomDomain-objects as value to a dart map
  static Map<String, List<CustomDomain>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<CustomDomain>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = CustomDomain.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'workspace',
    'hostname',
    'status',
    'ssl_status',
    'provider',
    'is_primary',
    'verified_at',
    'last_checked',
    'dns_target',
    'verification_token',
    'response_time',
    'certificate_expiry',
    'error_message',
    'created_at',
    'updated_at',
  };
}

