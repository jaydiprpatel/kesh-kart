import 'package:flutter_test/flutter_test.dart';
import 'package:kesh_kart/bedrock_client.dart';
import 'package:kesh_kart/services/typed_bedrock_service.dart';

void main() {
  test('TypedBedrockService client initialization and headers test', () {
    final client = BedrockClient.instance;
    expect(client.typed, isNotNull);

    final typedService = TypedBedrockService.instance;
    final apiClient = typedService.apiClient;

    expect(apiClient.basePath, equals(BedrockClient.baseUrl));
    expect(apiClient.defaultHeaderMap['X-Project-Key'], equals(BedrockClient.projectKey));
    expect(apiClient.defaultHeaderMap['X-Project-ID'], equals(BedrockClient.projectId));

    expect(typedService.v1, isNotNull);
    expect(typedService.api, isNotNull);
  });

  test('Typed SDK DTO models parse JSON cleanly', () {
    final doc = BedrockDocument.fromJson({
      'id': 'doc_123',
      'collection_name': 'appointments',
      'version': 2,
      'data': {'status': 'booked', 'shopId': 'shop_1'},
    });
    expect(doc.id, equals('doc_123'));
    expect(doc.collectionName, equals('appointments'));
    expect(doc.version, equals(2));
    expect(doc.data['status'], equals('booked'));

    final avail = KeshKartAvailabilityResult.fromJson({
      'is_bookable': true,
      'reason': '',
      'slot_buffer_minutes': 15,
      'weekly_schedule': {
        'monday': {'enabled': true}
      },
    });
    expect(avail.isValid, isTrue);
    expect(avail.isBookable, isTrue);
    expect(avail.slotBufferMinutes, equals(15));
    expect(avail.weeklySchedule['monday']['enabled'], isTrue);

    final seat = BookableSeat.fromJson({'id': 'seat_1', 'name': 'Chair 1'});
    expect(seat.id, equals('seat_1'));
    expect(seat.name, equals('Chair 1'));
    expect(seat.toMap(), equals({'id': 'seat_1', 'name': 'Chair 1'}));
  });
}
