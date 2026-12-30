//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class PaginatedOrganizationList {
  /// Returns a new [PaginatedOrganizationList] instance.
  PaginatedOrganizationList({
    required this.count,
    this.next,
    this.previous,
    this.results = const [],
  });

  int count;

  String? next;

  String? previous;

  List<Organization> results;

  @override
  bool operator ==(Object other) => identical(this, other) || other is PaginatedOrganizationList &&
    other.count == count &&
    other.next == next &&
    other.previous == previous &&
    _deepEquality.equals(other.results, results);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (count.hashCode) +
    (next == null ? 0 : next!.hashCode) +
    (previous == null ? 0 : previous!.hashCode) +
    (results.hashCode);

  @override
  String toString() => 'PaginatedOrganizationList[count=$count, next=$next, previous=$previous, results=$results]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'count'] = this.count;
    if (this.next != null) {
      json[r'next'] = this.next;
    } else {
      json[r'next'] = null;
    }
    if (this.previous != null) {
      json[r'previous'] = this.previous;
    } else {
      json[r'previous'] = null;
    }
      json[r'results'] = this.results;
    return json;
  }

  /// Returns a new [PaginatedOrganizationList] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static PaginatedOrganizationList? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        assert(json.containsKey(r'count'), 'Required key "PaginatedOrganizationList[count]" is missing from JSON.');
        assert(json[r'count'] != null, 'Required key "PaginatedOrganizationList[count]" has a null value in JSON.');
        assert(json.containsKey(r'results'), 'Required key "PaginatedOrganizationList[results]" is missing from JSON.');
        assert(json[r'results'] != null, 'Required key "PaginatedOrganizationList[results]" has a null value in JSON.');
        return true;
      }());

      return PaginatedOrganizationList(
        count: mapValueOfType<int>(json, r'count')!,
        next: mapValueOfType<String>(json, r'next'),
        previous: mapValueOfType<String>(json, r'previous'),
        results: Organization.listFromJson(json[r'results']),
      );
    }
    return null;
  }

  static List<PaginatedOrganizationList> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <PaginatedOrganizationList>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = PaginatedOrganizationList.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, PaginatedOrganizationList> mapFromJson(dynamic json) {
    final map = <String, PaginatedOrganizationList>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = PaginatedOrganizationList.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of PaginatedOrganizationList-objects as value to a dart map
  static Map<String, List<PaginatedOrganizationList>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<PaginatedOrganizationList>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = PaginatedOrganizationList.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
    'count',
    'results',
  };
}

