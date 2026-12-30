//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class QRCodeRequest {
  /// Returns a new [QRCodeRequest] instance.
  QRCodeRequest({
    required this.smartLink,
    this.style,
    this.foregroundColor,
    this.backgroundColor,
    this.transparentBackground,
    this.logo,
    this.frame,
    this.margin,
    this.errorCorrection,
    this.imageFormat,
    this.size,
    this.isActive,
  });

  int smartLink;

  Object? style;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? foregroundColor;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? backgroundColor;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? transparentBackground;

  MultipartFile? logo;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? frame;

  /// Minimum value: -9223372036854775808
  /// Maximum value: 9223372036854775807
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? margin;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  ErrorCorrectionEnum? errorCorrection;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  ImageFormatEnum? imageFormat;

  /// Minimum value: -9223372036854775808
  /// Maximum value: 9223372036854775807
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? size;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isActive;

  @override
  bool operator ==(Object other) => identical(this, other) || other is QRCodeRequest &&
    other.smartLink == smartLink &&
    other.style == style &&
    other.foregroundColor == foregroundColor &&
    other.backgroundColor == backgroundColor &&
    other.transparentBackground == transparentBackground &&
    other.logo == logo &&
    other.frame == frame &&
    other.margin == margin &&
    other.errorCorrection == errorCorrection &&
    other.imageFormat == imageFormat &&
    other.size == size &&
    other.isActive == isActive;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (smartLink.hashCode) +
    (style == null ? 0 : style!.hashCode) +
    (foregroundColor == null ? 0 : foregroundColor!.hashCode) +
    (backgroundColor == null ? 0 : backgroundColor!.hashCode) +
    (transparentBackground == null ? 0 : transparentBackground!.hashCode) +
    (logo == null ? 0 : logo!.hashCode) +
    (frame == null ? 0 : frame!.hashCode) +
    (margin == null ? 0 : margin!.hashCode) +
    (errorCorrection == null ? 0 : errorCorrection!.hashCode) +
    (imageFormat == null ? 0 : imageFormat!.hashCode) +
    (size == null ? 0 : size!.hashCode) +
    (isActive == null ? 0 : isActive!.hashCode);

  @override
  String toString() => 'QRCodeRequest[smartLink=$smartLink, style=$style, foregroundColor=$foregroundColor, backgroundColor=$backgroundColor, transparentBackground=$transparentBackground, logo=$logo, frame=$frame, margin=$margin, errorCorrection=$errorCorrection, imageFormat=$imageFormat, size=$size, isActive=$isActive]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'smart_link'] = this.smartLink;
    if (this.style != null) {
      json[r'style'] = this.style;
    } else {
      json[r'style'] = null;
    }
    if (this.foregroundColor != null) {
      json[r'foreground_color'] = this.foregroundColor;
    } else {
      json[r'foreground_color'] = null;
    }
    if (this.backgroundColor != null) {
      json[r'background_color'] = this.backgroundColor;
    } else {
      json[r'background_color'] = null;
    }
    if (this.transparentBackground != null) {
      json[r'transparent_background'] = this.transparentBackground;
    } else {
      json[r'transparent_background'] = null;
    }
    if (this.logo != null) {
      json[r'logo'] = this.logo;
    } else {
      json[r'logo'] = null;
    }
    if (this.frame != null) {
      json[r'frame'] = this.frame;
    } else {
      json[r'frame'] = null;
    }
    if (this.margin != null) {
      json[r'margin'] = this.margin;
    } else {
      json[r'margin'] = null;
    }
    if (this.errorCorrection != null) {
      json[r'error_correction'] = this.errorCorrection;
    } else {
      json[r'error_correction'] = null;
    }
    if (this.imageFormat != null) {
      json[r'image_format'] = this.imageFormat;
    } else {
      json[r'image_format'] = null;
    }
    if (this.size != null) {
      json[r'size'] = this.size;
    } else {
      json[r'size'] = null;
    }
    if (this.isActive != null) {
      json[r'is_active'] = this.isActive;
    } else {
      json[r'is_active'] = null;
    }
    return json;
  }

  /// Returns a new [QRCodeRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static QRCodeRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'smart_link'), 'Required key "QRCodeRequest[smart_link]" is missing from JSON.');
        assert(json[r'smart_link'] != null, 'Required key "QRCodeRequest[smart_link]" has a null value in JSON.');
        return true;
      }());

      return QRCodeRequest(
        smartLink: mapValueOfType<int>(json, r'smart_link')!,
        style: mapValueOfType<Object>(json, r'style'),
        foregroundColor: mapValueOfType<String>(json, r'foreground_color'),
        backgroundColor: mapValueOfType<String>(json, r'background_color'),
        transparentBackground: mapValueOfType<bool>(json, r'transparent_background'),
        logo: null, // No support for decoding binary content from JSON
        frame: mapValueOfType<String>(json, r'frame'),
        margin: mapValueOfType<int>(json, r'margin'),
        errorCorrection: ErrorCorrectionEnum.fromJson(json[r'error_correction']),
        imageFormat: ImageFormatEnum.fromJson(json[r'image_format']),
        size: mapValueOfType<int>(json, r'size'),
        isActive: mapValueOfType<bool>(json, r'is_active'),
      );
    }
    return null;
  }

  static List<QRCodeRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <QRCodeRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = QRCodeRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, QRCodeRequest> mapFromJson(dynamic json) {
    final map = <String, QRCodeRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = QRCodeRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of QRCodeRequest-objects as value to a dart map
  static Map<String, List<QRCodeRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<QRCodeRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = QRCodeRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'smart_link',
  };
}

