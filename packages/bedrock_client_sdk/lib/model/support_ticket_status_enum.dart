//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `OPEN` - Open * `IN_PROGRESS` - In Progress * `RESOLVED` - Resolved * `CLOSED` - Closed * `DELETED` - Deleted
enum SupportTicketStatusEnum {
  OPEN._(r'OPEN'),
  IN_PROGRESS._(r'IN_PROGRESS'),
  RESOLVED._(r'RESOLVED'),
  CLOSED._(r'CLOSED'),
  DELETED._(r'DELETED'),
  ;

  /// Instantiate a new enum with the provided value.
  const SupportTicketStatusEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [SupportTicketStatusEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static SupportTicketStatusEnum? fromJson(dynamic value) => SupportTicketStatusEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [SupportTicketStatusEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<SupportTicketStatusEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <SupportTicketStatusEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = SupportTicketStatusEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [SupportTicketStatusEnum] to String,
/// and [decode] dynamic data back to [SupportTicketStatusEnum].
class SupportTicketStatusEnumTypeTransformer {
  factory SupportTicketStatusEnumTypeTransformer() => _instance ??= const SupportTicketStatusEnumTypeTransformer._();

  const SupportTicketStatusEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(SupportTicketStatusEnum data) => data._value;

  /// Returns the instance of [SupportTicketStatusEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  SupportTicketStatusEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is SupportTicketStatusEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'OPEN': return SupportTicketStatusEnum.OPEN;
        case r'IN_PROGRESS': return SupportTicketStatusEnum.IN_PROGRESS;
        case r'RESOLVED': return SupportTicketStatusEnum.RESOLVED;
        case r'CLOSED': return SupportTicketStatusEnum.CLOSED;
        case r'DELETED': return SupportTicketStatusEnum.DELETED;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static SupportTicketStatusEnumTypeTransformer? _instance;
}

