//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class Feedback {
  /// Returns a new [Feedback] instance.
  Feedback({
    required this.id,
    required this.username,
    required this.createdAt,
    required this.updatedAt,
    required this.score,
    this.comment,
    required this.user,
  });

  int id;

  String username;

  DateTime createdAt;

  DateTime updatedAt;

  /// Minimum value: -9223372036854775808
  /// Maximum value: 9223372036854775807
  int score;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? comment;

  String user;

  @override
  bool operator ==(Object other) => identical(this, other) || other is Feedback &&
    other.id == id &&
    other.username == username &&
    other.createdAt == createdAt &&
    other.updatedAt == updatedAt &&
    other.score == score &&
    other.comment == comment &&
    other.user == user;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (id.hashCode) +
    (username.hashCode) +
    (createdAt.hashCode) +
    (updatedAt.hashCode) +
    (score.hashCode) +
    (comment == null ? 0 : comment!.hashCode) +
    (user.hashCode);

  @override
  String toString() => 'Feedback[id=$id, username=$username, createdAt=$createdAt, updatedAt=$updatedAt, score=$score, comment=$comment, user=$user]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'id'] = this.id;
      json[r'username'] = this.username;
      json[r'created_at'] = this.createdAt.toUtc().toIso8601String();
      json[r'updated_at'] = this.updatedAt.toUtc().toIso8601String();
      json[r'score'] = this.score;
    if (this.comment != null) {
      json[r'comment'] = this.comment;
    } else {
      json[r'comment'] = null;
    }
      json[r'user'] = this.user;
    return json;
  }

  /// Returns a new [Feedback] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static Feedback? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'id'), 'Required key "Feedback[id]" is missing from JSON.');
        assert(json[r'id'] != null, 'Required key "Feedback[id]" has a null value in JSON.');
        assert(json.containsKey(r'username'), 'Required key "Feedback[username]" is missing from JSON.');
        assert(json[r'username'] != null, 'Required key "Feedback[username]" has a null value in JSON.');
        assert(json.containsKey(r'created_at'), 'Required key "Feedback[created_at]" is missing from JSON.');
        assert(json[r'created_at'] != null, 'Required key "Feedback[created_at]" has a null value in JSON.');
        assert(json.containsKey(r'updated_at'), 'Required key "Feedback[updated_at]" is missing from JSON.');
        assert(json[r'updated_at'] != null, 'Required key "Feedback[updated_at]" has a null value in JSON.');
        assert(json.containsKey(r'score'), 'Required key "Feedback[score]" is missing from JSON.');
        assert(json[r'score'] != null, 'Required key "Feedback[score]" has a null value in JSON.');
        assert(json.containsKey(r'user'), 'Required key "Feedback[user]" is missing from JSON.');
        assert(json[r'user'] != null, 'Required key "Feedback[user]" has a null value in JSON.');
        return true;
      }());

      return Feedback(
        id: mapValueOfType<int>(json, r'id')!,
        username: mapValueOfType<String>(json, r'username')!,
        createdAt: mapDateTime(json, r'created_at', r'')!,
        updatedAt: mapDateTime(json, r'updated_at', r'')!,
        score: mapValueOfType<int>(json, r'score')!,
        comment: mapValueOfType<String>(json, r'comment'),
        user: mapValueOfType<String>(json, r'user')!,
      );
    }
    return null;
  }

  static List<Feedback> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <Feedback>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = Feedback.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, Feedback> mapFromJson(dynamic json) {
    final map = <String, Feedback>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = Feedback.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of Feedback-objects as value to a dart map
  static Map<String, List<Feedback>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<Feedback>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = Feedback.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'id',
    'username',
    'created_at',
    'updated_at',
    'score',
    'user',
  };
}

