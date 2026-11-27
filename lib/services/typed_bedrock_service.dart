import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:bedrock_client_sdk/api.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../bedrock_client.dart';
import 'auth_token_store.dart';
import 'web_credential_client.dart';

class _StoreBearerAuth implements Authentication {
  String? _cachedOverrideToken;

  set overrideToken(String? token) {
    _cachedOverrideToken = token;
  }

  @override
  Future<void> applyToParams(
    List<QueryParam> queryParams,
    Map<String, String> headerParams,
  ) async {
    var token = _cachedOverrideToken ?? await AuthTokenStore.readAccessToken();
    if (token == null || token.isEmpty) {
      await BedrockClient.instance.restoreSession();
      token = await AuthTokenStore.readAccessToken();
    }
    if (token != null && token.isNotEmpty) {
      headerParams['Authorization'] = 'Bearer $token';
    }
  }
}

/// Strongly-typed representation of a Bedrock BaaS document.
class BedrockDocument {
  final String id;
  final String collectionName;
  final Map<String, dynamic> data;
  final int version;
  final String? error;

  const BedrockDocument({
    required this.id,
    required this.collectionName,
    required this.data,
    this.version = 1,
    this.error,
  });

  factory BedrockDocument.fromJson(Map<String, dynamic> json) {
    final rawData = json['data'];
    final parsedData = rawData is Map
        ? Map<String, dynamic>.from(rawData)
        : Map<String, dynamic>.from(json);
    return BedrockDocument(
      id: (json['id'] ?? parsedData['id'] ?? '').toString(),
      collectionName:
          (json['collection_name'] ?? json['collection'] ?? '').toString(),
      data: parsedData,
      version: json['version'] is num ? (json['version'] as num).toInt() : 1,
      error: json['error']?.toString(),
    );
  }
}

/// Strongly-typed barber public availability response.
class KeshKartAvailabilityResult {
  final bool isBookable;
  final String reason;
  final Map<String, dynamic> weeklySchedule;
  final int slotBufferMinutes;
  final String? error;

  const KeshKartAvailabilityResult({
    required this.isBookable,
    this.reason = '',
    this.weeklySchedule = const {},
    this.slotBufferMinutes = 0,
    this.error,
  });

  bool get isValid => error == null;

  factory KeshKartAvailabilityResult.fromJson(Map<String, dynamic> json) {
    final schedule = json['weekly_schedule'];
    return KeshKartAvailabilityResult(
      isBookable: json['is_bookable'] == true,
      reason: json['reason']?.toString() ?? '',
      weeklySchedule: schedule is Map
          ? Map<String, dynamic>.from(schedule)
          : const {},
      slotBufferMinutes: json['slot_buffer_minutes'] is num
          ? (json['slot_buffer_minutes'] as num).toInt()
          : 0,
      error: json['error']?.toString(),
    );
  }
}

/// Strongly-typed bookable salon seat.
class BookableSeat {
  final String id;
  final String name;

  const BookableSeat({required this.id, required this.name});

  factory BookableSeat.fromJson(Map<String, dynamic> json) {
    return BookableSeat(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toMap() => {'id': id, 'name': name};
}

/// Strongly-typed result of an appointment booking request.
class AppointmentBookingResult {
  final bool success;
  final BedrockDocument? document;
  final String? error;

  const AppointmentBookingResult({
    required this.success,
    this.document,
    this.error,
  });
}

/// Typed Bedrock BaaS Service for Flutter.
///
/// Wraps the auto-generated OpenAPI 3.1 `bedrock_client_sdk` to provide
/// strongly-typed endpoints, compile-time checked request/response models,
/// and automatic JWT bearer token authentication from [AuthTokenStore].
class TypedBedrockService {
  static final TypedBedrockService instance = TypedBedrockService._internal();
  TypedBedrockService._internal();

  static final Random _random = Random.secure();
  ApiClient? _apiClient;
  final _StoreBearerAuth _bearerAuth = _StoreBearerAuth();

  /// Returns the configured, authenticated [ApiClient].
  ApiClient get apiClient {
    if (_apiClient == null) {
      _apiClient = ApiClient(
        basePath: BedrockClient.baseUrl,
        authentication: _bearerAuth,
      );
      _apiClient!.client = createCredentialClient();
      _apiClient!.addDefaultHeader('X-Project-Key', BedrockClient.projectKey);
      _apiClient!.addDefaultHeader('X-Project-ID', BedrockClient.projectId);
      if (kIsWeb) {
        _apiClient!.addDefaultHeader('X-KeshKart-Web-Client', '1');
      }
    }
    return _apiClient!;
  }

  /// Auto-generated V1 API endpoints.
  V1Api get v1 => V1Api(apiClient);

  /// Auto-generated BaaS Core API endpoints.
  ApiApi get api => ApiApi(apiClient);

  /// Synchronize JWT bearer token from secure storage to ApiClient.
  Future<void> syncAuthToken() async {
    _bearerAuth.overrideToken = await AuthTokenStore.readAccessToken();
  }

  Future<http.Response> _invokeWithRefresh(
    Future<http.Response> Function() requestCall,
  ) async {
    final response = await requestCall().timeout(BedrockClient.requestTimeout);
    if (response.statusCode == 401) {
      final refreshed = await BedrockClient.instance.refreshAccessToken();
      if (refreshed) {
        _bearerAuth.overrideToken = null;
        return requestCall().timeout(BedrockClient.requestTimeout);
      }
    }
    return response;
  }

  static String _newMutationId() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
  }

  Map<String, dynamic>? _decodeJsonMap(String body) {
    if (body.isEmpty) return null;
    try {
      final decoded = jsonDecode(body);
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  /// Fetch a single document by ID using the generated SDK route.
  Future<BedrockDocument?> getDocument(
    String collection,
    String documentId,
  ) async {
    try {
      final response = await _invokeWithRefresh(
        () => api.apiV1DocumentsRetrieveWithHttpInfo(documentId),
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final decoded = _decodeJsonMap(response.body);
        if (decoded != null) {
          return BedrockDocument.fromJson(decoded);
        }
      }
    } catch (_) {
      // Fallback handled by null return
    }
    return null;
  }

  /// Query a collection with optional query parameters.
  Future<List<BedrockDocument>> queryCollection(
    String collection, {
    Map<String, String>? params,
  }) async {
    try {
      final queryParams = <QueryParam>[];
      params?.forEach((k, v) => queryParams.add(QueryParam(k, v)));
      final response = await _invokeWithRefresh(
        () => apiClient.invokeAPI(
          '/api/v1/collections/${Uri.encodeComponent(collection)}/',
          'GET',
          queryParams,
          null,
          <String, String>{},
          <String, String>{},
          null,
        ),
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final decoded = jsonDecode(response.body);
        final list = decoded is List
            ? decoded
            : (decoded is Map ? (decoded['documents'] ?? decoded['results']) : null);
        if (list is List) {
          return list
              .whereType<Map>()
              .map((m) => BedrockDocument.fromJson(Map<String, dynamic>.from(m)))
              .toList();
        }
      }
    } catch (_) {}
    return const [];
  }

  /// Patch/update a document using the generated SDK `PATCH /api/v1/documents/{id}/`.
  Future<BedrockDocument?> updateDocument(
    String collection,
    String documentId,
    Map<String, dynamic> patch,
  ) async {
    try {
      final mutationId = _newMutationId();
      final response = await _invokeWithRefresh(
        () => apiClient.invokeAPI(
          '/api/v1/documents/${Uri.encodeComponent(documentId)}/',
          'PATCH',
          const <QueryParam>[],
          {'collection': collection, 'patch': patch},
          {'X-Mutation-ID': mutationId},
          const <String, String>{},
          'application/json',
        ),
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final decoded = _decodeJsonMap(response.body);
        if (decoded != null) {
          return BedrockDocument.fromJson(decoded);
        }
      }
    } catch (_) {}
    return null;
  }

  /// Create an appointment via `POST /api/v1/collections/appointments/` with idempotency key.
  Future<AppointmentBookingResult> createAppointment(
    Map<String, dynamic> payload,
  ) async {
    try {
      final mutationId = _newMutationId();
      final response = await _invokeWithRefresh(
        () => apiClient.invokeAPI(
          '/api/v1/collections/appointments/',
          'POST',
          const <QueryParam>[],
          payload,
          {'X-Mutation-ID': mutationId},
          const <String, String>{},
          'application/json',
        ),
      );
      final decoded = _decodeJsonMap(response.body);
      if (response.statusCode >= 200 &&
          response.statusCode < 300 &&
          decoded != null) {
        return AppointmentBookingResult(
          success: true,
          document: BedrockDocument.fromJson(decoded),
        );
      }
      return AppointmentBookingResult(
        success: false,
        error: decoded?['error']?.toString() ??
            'Could not create booking (${response.statusCode}).',
      );
    } catch (e) {
      return AppointmentBookingResult(success: false, error: e.toString());
    }
  }

  /// Fetch public availability for a barber shop on a given `yyyy-MM-dd` date.
  Future<KeshKartAvailabilityResult?> getPublicAvailability(
    String shopId, {
    required String date,
  }) async {
    try {
      final response = await _invokeWithRefresh(
        () => apiClient.invokeAPI(
          '/api/v1/payments/keshkart/barbers/${Uri.encodeComponent(shopId)}/availability/',
          'GET',
          [QueryParam('date', date)],
          null,
          const <String, String>{},
          const <String, String>{},
          null,
        ),
      );
      final decoded = _decodeJsonMap(response.body);
      if (response.statusCode >= 200 &&
          response.statusCode < 300 &&
          decoded != null) {
        return KeshKartAvailabilityResult.fromJson(decoded);
      }
      if (decoded != null && decoded['error'] != null) {
        return KeshKartAvailabilityResult(
          isBookable: false,
          error: decoded['error']?.toString(),
        );
      }
    } catch (_) {}
    return null;
  }

  /// Fetch active bookable seats for a barber shop using the generated SDK route.
  Future<List<BookableSeat>> getBookableSeats(String shopId) async {
    try {
      final response = await _invokeWithRefresh(
        () => api.apiV1PaymentsKeshkartBarbersSeatsRetrieveWithHttpInfo(shopId),
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final decoded = _decodeJsonMap(response.body);
        final rawSeats = decoded?['seats'];
        if (rawSeats is List) {
          return rawSeats
              .whereType<Map>()
              .map((s) => BookableSeat.fromJson(Map<String, dynamic>.from(s)))
              .where((s) => s.id.isNotEmpty && s.name.isNotEmpty)
              .toList();
        }
      }
    } catch (_) {}
    return const [];
  }
}
