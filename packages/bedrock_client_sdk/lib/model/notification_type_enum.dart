//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

/// * `INVITATION_RECEIVED` - Invitation Received * `WEBHOOK_FAILURE` - Webhook Failure * `API_KEY_EXPIRING` - API Key Expiring * `SUBSCRIPTION_REMINDER` - Subscription Reminder * `RATE_LIMIT_EXCEEDED` - Rate Limit Exceeded * `BILLING_EVENT` - Billing Event * `NEW_TICKET` - New Ticket * `NEW_CUSTOMER_REPLY` - New Customer Reply * `TICKET_CLOSED` - Ticket Closed
enum NotificationTypeEnum {
  INVITATION_RECEIVED._(r'INVITATION_RECEIVED'),
  WEBHOOK_FAILURE._(r'WEBHOOK_FAILURE'),
  API_KEY_EXPIRING._(r'API_KEY_EXPIRING'),
  SUBSCRIPTION_REMINDER._(r'SUBSCRIPTION_REMINDER'),
  RATE_LIMIT_EXCEEDED._(r'RATE_LIMIT_EXCEEDED'),
  BILLING_EVENT._(r'BILLING_EVENT'),
  NEW_TICKET._(r'NEW_TICKET'),
  NEW_CUSTOMER_REPLY._(r'NEW_CUSTOMER_REPLY'),
  TICKET_CLOSED._(r'TICKET_CLOSED'),
  ;

  /// Instantiate a new enum with the provided value.
  const NotificationTypeEnum._(this._value);

  /// The underlying value of this enum member.
  final String _value;

  @override
  String toString() => _value;

  /// Encodes this enum as a value suitable for JSON.
  String toJson() => _value;

  /// Returns the instance of [NotificationTypeEnum] that was successfully decoded
  /// from the passed [value] on success, null otherwise.
  static NotificationTypeEnum? fromJson(dynamic value) => NotificationTypeEnumTypeTransformer().decode(value);

  /// Returns a [List] containing instances of [NotificationTypeEnum]
  /// that were successfully decoded from the passed [JSON][json].
  static List<NotificationTypeEnum> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <NotificationTypeEnum>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = NotificationTypeEnum.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}

/// Transformation class that can [encode] an instance of [NotificationTypeEnum] to String,
/// and [decode] dynamic data back to [NotificationTypeEnum].
class NotificationTypeEnumTypeTransformer {
  factory NotificationTypeEnumTypeTransformer() => _instance ??= const NotificationTypeEnumTypeTransformer._();

  const NotificationTypeEnumTypeTransformer._();

  /// Encodes this enum as a value suitable for JSON.
  String encode(NotificationTypeEnum data) => data._value;

  /// Returns the instance of [NotificationTypeEnum] that was successfully decoded
  /// from the passed [data] value on success, null otherwise.
  ///
  /// If [allowNull] is true and the [dynamic value][data] cannot be decoded successfully,
  /// then null is returned. However, if [allowNull] is false and the [dynamic value][data]
  /// cannot be decoded successfully, then an [UnimplementedError] is thrown.
  ///
  /// The [allowNull] is very handy when an API changes and a new enum value is added or removed,
  /// and users are still using an old app with the old code.
  NotificationTypeEnum? decode(dynamic data, {bool allowNull = true}) {
    if (data is NotificationTypeEnum) {
      return data;
    }
    if (data != null) {
      switch (data) {
        case r'INVITATION_RECEIVED': return NotificationTypeEnum.INVITATION_RECEIVED;
        case r'WEBHOOK_FAILURE': return NotificationTypeEnum.WEBHOOK_FAILURE;
        case r'API_KEY_EXPIRING': return NotificationTypeEnum.API_KEY_EXPIRING;
        case r'SUBSCRIPTION_REMINDER': return NotificationTypeEnum.SUBSCRIPTION_REMINDER;
        case r'RATE_LIMIT_EXCEEDED': return NotificationTypeEnum.RATE_LIMIT_EXCEEDED;
        case r'BILLING_EVENT': return NotificationTypeEnum.BILLING_EVENT;
        case r'NEW_TICKET': return NotificationTypeEnum.NEW_TICKET;
        case r'NEW_CUSTOMER_REPLY': return NotificationTypeEnum.NEW_CUSTOMER_REPLY;
        case r'TICKET_CLOSED': return NotificationTypeEnum.TICKET_CLOSED;
        default:
          if (!allowNull) {
            throw ArgumentError('Unknown enum value to decode: $data');
          }
      }
    }
    return null;
  }

  /// The singleton instance of this transformer.
  static NotificationTypeEnumTypeTransformer? _instance;
}

