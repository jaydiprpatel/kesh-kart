//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PatchedWorkspaceBrandingRequest {
  /// Returns a new [PatchedWorkspaceBrandingRequest] instance.
  PatchedWorkspaceBrandingRequest({
    this.logo,
    this.favicon,
    this.brandColorPrimary,
    this.brandColorSecondary,
    this.loginBackground,
    this.emailTemplateHeader,
    this.emailTemplateFooter,
    this.customDomainBrandingUrl,
    this.footerCustomization,
    this.browserTitle,
    this.defaultQrColor,
    this.defaultQrLogo,
    this.workspace,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? logo;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? favicon;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? brandColorPrimary;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? brandColorSecondary;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? loginBackground;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? emailTemplateHeader;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? emailTemplateFooter;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? customDomainBrandingUrl;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? footerCustomization;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? browserTitle;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultQrColor;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultQrLogo;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? workspace;

  @override
  bool operator ==(Object other) => identical(this, other) || other is PatchedWorkspaceBrandingRequest &&
    other.logo == logo &&
    other.favicon == favicon &&
    other.brandColorPrimary == brandColorPrimary &&
    other.brandColorSecondary == brandColorSecondary &&
    other.loginBackground == loginBackground &&
    other.emailTemplateHeader == emailTemplateHeader &&
    other.emailTemplateFooter == emailTemplateFooter &&
    other.customDomainBrandingUrl == customDomainBrandingUrl &&
    other.footerCustomization == footerCustomization &&
    other.browserTitle == browserTitle &&
    other.defaultQrColor == defaultQrColor &&
    other.defaultQrLogo == defaultQrLogo &&
    other.workspace == workspace;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (logo == null ? 0 : logo!.hashCode) +
    (favicon == null ? 0 : favicon!.hashCode) +
    (brandColorPrimary == null ? 0 : brandColorPrimary!.hashCode) +
    (brandColorSecondary == null ? 0 : brandColorSecondary!.hashCode) +
    (loginBackground == null ? 0 : loginBackground!.hashCode) +
    (emailTemplateHeader == null ? 0 : emailTemplateHeader!.hashCode) +
    (emailTemplateFooter == null ? 0 : emailTemplateFooter!.hashCode) +
    (customDomainBrandingUrl == null ? 0 : customDomainBrandingUrl!.hashCode) +
    (footerCustomization == null ? 0 : footerCustomization!.hashCode) +
    (browserTitle == null ? 0 : browserTitle!.hashCode) +
    (defaultQrColor == null ? 0 : defaultQrColor!.hashCode) +
    (defaultQrLogo == null ? 0 : defaultQrLogo!.hashCode) +
    (workspace == null ? 0 : workspace!.hashCode);

  @override
  String toString() => 'PatchedWorkspaceBrandingRequest[logo=$logo, favicon=$favicon, brandColorPrimary=$brandColorPrimary, brandColorSecondary=$brandColorSecondary, loginBackground=$loginBackground, emailTemplateHeader=$emailTemplateHeader, emailTemplateFooter=$emailTemplateFooter, customDomainBrandingUrl=$customDomainBrandingUrl, footerCustomization=$footerCustomization, browserTitle=$browserTitle, defaultQrColor=$defaultQrColor, defaultQrLogo=$defaultQrLogo, workspace=$workspace]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.logo != null) {
      json[r'logo'] = this.logo;
    } else {
      json[r'logo'] = null;
    }
    if (this.favicon != null) {
      json[r'favicon'] = this.favicon;
    } else {
      json[r'favicon'] = null;
    }
    if (this.brandColorPrimary != null) {
      json[r'brand_color_primary'] = this.brandColorPrimary;
    } else {
      json[r'brand_color_primary'] = null;
    }
    if (this.brandColorSecondary != null) {
      json[r'brand_color_secondary'] = this.brandColorSecondary;
    } else {
      json[r'brand_color_secondary'] = null;
    }
    if (this.loginBackground != null) {
      json[r'login_background'] = this.loginBackground;
    } else {
      json[r'login_background'] = null;
    }
    if (this.emailTemplateHeader != null) {
      json[r'email_template_header'] = this.emailTemplateHeader;
    } else {
      json[r'email_template_header'] = null;
    }
    if (this.emailTemplateFooter != null) {
      json[r'email_template_footer'] = this.emailTemplateFooter;
    } else {
      json[r'email_template_footer'] = null;
    }
    if (this.customDomainBrandingUrl != null) {
      json[r'custom_domain_branding_url'] = this.customDomainBrandingUrl;
    } else {
      json[r'custom_domain_branding_url'] = null;
    }
    if (this.footerCustomization != null) {
      json[r'footer_customization'] = this.footerCustomization;
    } else {
      json[r'footer_customization'] = null;
    }
    if (this.browserTitle != null) {
      json[r'browser_title'] = this.browserTitle;
    } else {
      json[r'browser_title'] = null;
    }
    if (this.defaultQrColor != null) {
      json[r'default_qr_color'] = this.defaultQrColor;
    } else {
      json[r'default_qr_color'] = null;
    }
    if (this.defaultQrLogo != null) {
      json[r'default_qr_logo'] = this.defaultQrLogo;
    } else {
      json[r'default_qr_logo'] = null;
    }
    if (this.workspace != null) {
      json[r'workspace'] = this.workspace;
    } else {
      json[r'workspace'] = null;
    }
    return json;
  }

  /// Returns a new [PatchedWorkspaceBrandingRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PatchedWorkspaceBrandingRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        return true;
      }());

      return PatchedWorkspaceBrandingRequest(
        logo: mapValueOfType<String>(json, r'logo'),
        favicon: mapValueOfType<String>(json, r'favicon'),
        brandColorPrimary: mapValueOfType<String>(json, r'brand_color_primary'),
        brandColorSecondary: mapValueOfType<String>(json, r'brand_color_secondary'),
        loginBackground: mapValueOfType<String>(json, r'login_background'),
        emailTemplateHeader: mapValueOfType<String>(json, r'email_template_header'),
        emailTemplateFooter: mapValueOfType<String>(json, r'email_template_footer'),
        customDomainBrandingUrl: mapValueOfType<String>(json, r'custom_domain_branding_url'),
        footerCustomization: mapValueOfType<String>(json, r'footer_customization'),
        browserTitle: mapValueOfType<String>(json, r'browser_title'),
        defaultQrColor: mapValueOfType<String>(json, r'default_qr_color'),
        defaultQrLogo: mapValueOfType<String>(json, r'default_qr_logo'),
        workspace: mapValueOfType<int>(json, r'workspace'),
      );
    }
    return null;
  }

  static List<PatchedWorkspaceBrandingRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PatchedWorkspaceBrandingRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PatchedWorkspaceBrandingRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PatchedWorkspaceBrandingRequest> mapFromJson(dynamic json) {
    final map = <String, PatchedWorkspaceBrandingRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PatchedWorkspaceBrandingRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PatchedWorkspaceBrandingRequest-objects as value to a dart map
  static Map<String, List<PatchedWorkspaceBrandingRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PatchedWorkspaceBrandingRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PatchedWorkspaceBrandingRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

