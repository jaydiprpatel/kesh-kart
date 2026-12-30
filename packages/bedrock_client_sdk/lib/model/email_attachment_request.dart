//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EmailAttachmentRequest {
  /// Returns a new [EmailAttachmentRequest] instance.
  EmailAttachmentRequest({
    required this.fileName,
    required this.fileSize,
    required this.mimeType,
    required this.filePath,
  });

  String fileName;

  /// Minimum value: -9223372036854775808
  /// Maximum value: 9223372036854775807
  int fileSize;

  String mimeType;

  String filePath;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EmailAttachmentRequest &&
    other.fileName == fileName &&
    other.fileSize == fileSize &&
    other.mimeType == mimeType &&
    other.filePath == filePath;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (fileName.hashCode) +
    (fileSize.hashCode) +
    (mimeType.hashCode) +
    (filePath.hashCode);

  @override
  String toString() => 'EmailAttachmentRequest[fileName=$fileName, fileSize=$fileSize, mimeType=$mimeType, filePath=$filePath]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'file_name'] = this.fileName;
      json[r'file_size'] = this.fileSize;
      json[r'mime_type'] = this.mimeType;
      json[r'file_path'] = this.filePath;
    return json;
  }

  /// Returns a new [EmailAttachmentRequest] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EmailAttachmentRequest? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'file_name'), 'Required key "EmailAttachmentRequest[file_name]" is missing from JSON.');
        assert(json[r'file_name'] != null, 'Required key "EmailAttachmentRequest[file_name]" has a null value in JSON.');
        assert(json.containsKey(r'file_size'), 'Required key "EmailAttachmentRequest[file_size]" is missing from JSON.');
        assert(json[r'file_size'] != null, 'Required key "EmailAttachmentRequest[file_size]" has a null value in JSON.');
        assert(json.containsKey(r'mime_type'), 'Required key "EmailAttachmentRequest[mime_type]" is missing from JSON.');
        assert(json[r'mime_type'] != null, 'Required key "EmailAttachmentRequest[mime_type]" has a null value in JSON.');
        assert(json.containsKey(r'file_path'), 'Required key "EmailAttachmentRequest[file_path]" is missing from JSON.');
        assert(json[r'file_path'] != null, 'Required key "EmailAttachmentRequest[file_path]" has a null value in JSON.');
        return true;
      }());

      return EmailAttachmentRequest(
        fileName: mapValueOfType<String>(json, r'file_name')!,
        fileSize: mapValueOfType<int>(json, r'file_size')!,
        mimeType: mapValueOfType<String>(json, r'mime_type')!,
        filePath: mapValueOfType<String>(json, r'file_path')!,
      );
    }
    return null;
  }

  static List<EmailAttachmentRequest> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EmailAttachmentRequest>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EmailAttachmentRequest.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EmailAttachmentRequest> mapFromJson(dynamic json) {
    final map = <String, EmailAttachmentRequest>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EmailAttachmentRequest.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EmailAttachmentRequest-objects as value to a dart map
  static Map<String, List<EmailAttachmentRequest>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EmailAttachmentRequest>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EmailAttachmentRequest.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'file_name',
    'file_size',
    'mime_type',
    'file_path',
  };
}

