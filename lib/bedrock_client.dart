import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';

import 'services/auth_token_store.dart';
import 'services/web_credential_client.dart';
import 'services/typed_bedrock_service.dart';

class BedrockClient {
  // Override only in an isolated staging build. Production defaults remain
  // unchanged, so Cashfree sandbox activity cannot reach the live API.
  static const String baseUrl = String.fromEnvironment(
    'KESHKART_API_BASE_URL',
    defaultValue: 'https://api.keshkart.com',
  );
  static const String projectId = String.fromEnvironment(
    'KESHKART_PROJECT_ID',
    defaultValue: 'ceb4dcc9-6993-45c0-a2b2-15ee0617d29a',
  );
  static const String projectKey = String.fromEnvironment(
    'KESHKART_PROJECT_KEY',
    defaultValue: 'pk_prod_keshkart_android',
  );
  static const Duration requestTimeout = Duration(seconds: 20);

  static final BedrockClient _instance = BedrockClient._internal();
  static final Random _mutationRandom = Random.secure();
  static final http.Client _credentialClient = createCredentialClient();
  Future<bool>? _refreshInFlight;
  factory BedrockClient() => _instance;
  static BedrockClient get instance => _instance;
  BedrockClient._internal();

  /// Strongly-typed OpenAPI 3.1 SDK Client
  TypedBedrockService get typed => TypedBedrockService.instance;

  /// Output diagnostic logs only during debug builds to prevent sensitive URL
  /// or response leakage in production device logs.
  static void _log(String message) {
    if (kDebugMode) {
      debugPrint(message);
    }
  }

  /// The Bedrock idempotency store uses a UUID primary key. Keep the generated
  /// value stable for retries of the same request, but never use timestamp
  /// strings because they cannot be persisted by that UUID field.
  static String _newMutationId() {
    final bytes = List<int>.generate(
      16,
      (_) => _mutationRandom.nextInt(256),
      growable: false,
    );
    bytes[6] = (bytes[6] & 0x0f) | 0x40; // UUID v4
    bytes[8] = (bytes[8] & 0x3f) | 0x80; // RFC 4122 variant
    final hex =
        bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20)}';
  }

  Future<Map<String, dynamic>?> requestOtp(String phone) async {
    final uri = Uri.parse('$baseUrl/api/v1/auth/otp/request/');
    final response = await _sendWithRetry(
      'POST',
      uri,
      headers: _webClientHeaders({'Content-Type': 'application/json'}),
      body: {'project_key': projectKey, 'phone': phone},
    );
    final data = jsonDecode(response.body);
    if (data is Map<String, dynamic>) {
      if (response.statusCode < 200 || response.statusCode >= 300) {
        data['success'] = false;
        data['status_code'] = response.statusCode;
      }
      return data;
    }
    return null;
  }

  Future<Map<String, dynamic>?> verifyOtp(String phone, String otp) async {
    final response = await _publicRequest(
      'POST',
      'auth/otp/verify',
      body: {'project_key': projectKey, 'phone': phone, 'otp': otp},
    );

    if (response is Map<String, dynamic>) {
      final accessToken = response['access_token'];
      final refreshToken = response['refresh_token'];
      final userId = response['user_id'];
      if (accessToken != null) {
        await AuthTokenStore.writeTokens(
          accessToken: accessToken.toString(),
          refreshToken: refreshToken?.toString(),
        );
      }
      if (userId != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('bedrock_user_id', userId.toString());
      }
      return response;
    }
    return null;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    final refreshToken = await AuthTokenStore.readRefreshToken();
    try {
      await _authenticatedRequest(
        'POST',
        'auth/logout',
        body: refreshToken != null ? {'refresh_token': refreshToken} : null,
      );
    } catch (_) {
      // Ignore network errors during logout
    }
    await AuthTokenStore.clear();
    await prefs.remove('bedrock_user_id');
    await prefs.remove('isLoggedIn');
    await prefs.remove('role');
    await prefs.remove('user_id');
  }

  Future<bool> deleteAccount() async {
    final refreshToken = await AuthTokenStore.readRefreshToken();
    try {
      final res = await _authenticatedRequest(
        'POST',
        'auth/delete-account',
        body: refreshToken != null ? {'refresh_token': refreshToken} : null,
      );
      final deleted = res is Map && res['success'] == true;
      if (deleted) {
        await logout();
      }
      return deleted;
    } catch (_) {
      return false;
    }
  }

  Future<bool> recordAppOpen({
    String appVersion = '1.0.0',
    String platform = 'flutter',
    String? deviceId,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      var persistentDeviceId = deviceId ?? prefs.getString('device_id');
      if (persistentDeviceId == null || persistentDeviceId.isEmpty) {
        persistentDeviceId =
            'dev_${DateTime.now().millisecondsSinceEpoch}_${DateTime.now().microsecond % 10000}';
        await prefs.setString('device_id', persistentDeviceId);
      }
      final res = await _authenticatedRequest(
        'POST',
        'keshkart/app-open',
        body: {
          'app_version': appVersion,
          'platform': platform,
          'device_id': persistentDeviceId,
          'metadata': metadata ?? {},
        },
      );
      return res is Map && res['success'] == true;
    } catch (_) {
      return false;
    }
  }

  Future<Map<String, dynamic>?> loginWithTruecaller({
    String? userType,
    String? accessToken,
    String? authorizationCode,
    String? codeVerifier,
  }) async {
    final body = <String, dynamic>{'project_key': projectKey};
    if (userType != null && userType.isNotEmpty) {
      body['user_type'] = userType;
    }
    if (accessToken != null && accessToken.isNotEmpty) {
      body['access_token'] = accessToken;
    } else {
      body['authorization_code'] = authorizationCode;
      body['code_verifier'] = codeVerifier;
    }

    try {
      final response = await _sendWithRetry(
        'POST',
        Uri.parse('$baseUrl/api/v1/auth/truecaller/login/'),
        headers: _webClientHeaders({'Content-Type': 'application/json'}),
        body: body,
      );
      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) return null;

      if (response.statusCode >= 200 && response.statusCode < 300) {
        await _storeAuthTokens(decoded);
      } else {
        decoded['success'] = false;
        decoded['status_code'] = response.statusCode;
      }
      return decoded;
    } catch (e) {
      _log('Truecaller Login Error: $e');
      return {'success': false, 'error': e.toString()};
    }
  }

  Future<void> _storeAuthTokens(Map<String, dynamic> response) async {
    final prefs = await SharedPreferences.getInstance();
    final accessToken = response['access_token'];
    final refreshToken = response['refresh_token'];
    final userId = response['user_id'];
    if (accessToken != null) {
      await AuthTokenStore.writeTokens(
        accessToken: accessToken.toString(),
        refreshToken: refreshToken?.toString(),
      );
    }
    if (userId != null) {
      await prefs.setString('bedrock_user_id', userId.toString());
    }
  }

  /// Generic authenticated POST to create a document.
  Future<Map<String, dynamic>?> createDocument(
    String collection,
    Map<String, dynamic> data, {
    String? mutationId,
    bool preserveError = false,
  }) async {
    return await _authenticatedRequest(
          'POST',
          'collections/$collection',
          body: data,
          mutationId: mutationId,
          preserveError: preserveError,
        )
        as Map<String, dynamic>?;
  }

  /// Updates the signed-in barber's own public open/closed state without
  /// relying on legacy generic-document ownership metadata.
  Future<Map<String, dynamic>?> setKeshKartShopStatus(bool isOpen) async {
    final response = await _authenticatedRequest(
      'POST',
      'keshkart/shop-status',
      body: {'is_open': isOpen},
      preserveError: true,
    );
    return response is Map<String, dynamic> ? response : null;
  }

  /// Reads the server-curated customer directory.  Barber profiles themselves
  /// remain private; this endpoint returns only approved, live shop details.
  Future<List<dynamic>> discoverKeshKartBarbers({
    bool throwOnError = false,
  }) async {
    final response = await _authenticatedRequest('GET', 'keshkart/discover');
    if (response is Map<String, dynamic>) {
      final barbers = response['barbers'];
      if (barbers is List) return barbers;
    }
    if (throwOnError) {
      throw StateError('Barber directory could not be loaded.');
    }
    return [];
  }

  /// Generic authenticated GET to fetch a single document.
  Future<Map<String, dynamic>?> getDocument(
    String collection,
    String documentId,
  ) async {
    return await _authenticatedRequest('GET', 'documents/$documentId')
        as Map<String, dynamic>?;
  }

  /// Generic authenticated PATCH to update a document.
  Future<Map<String, dynamic>?> updateDocument(
    String collection,
    String documentId,
    Map<String, dynamic> data,
  ) async {
    return await _authenticatedRequest(
          'PATCH',
          'documents/$documentId',
          body: {
            'collection': collection,
            'project_id': projectId,
            'patch': data,
          },
        )
        as Map<String, dynamic>?;
  }

  /// Generic authenticated GET to query a collection.
  Future<List<dynamic>> queryCollection(
    String collection, {
    Map<String, String>? params,
    bool throwOnError = false,
  }) async {
    final filters =
        (params ?? {}).entries
            .map((entry) => [entry.key, '==', entry.value])
            .toList();

    final response = await _authenticatedRequest(
      'POST',
      'query',
      body: {
        'collection': collection,
        'project_id': projectId,
        'filters': filters,
        'limit': 100,
      },
    );

    if (response is Map<String, dynamic>) {
      final rows = response['results'] ?? response['data'];
      if (rows is List) {
        return rows.map((row) {
          if (row is! Map<String, dynamic>) return row;
          final data = row['data'];
          if (data is Map<String, dynamic>) {
            return {...row, ...data, 'data': data, 'id': row['id']};
          }
          return row;
        }).toList();
      }
    }
    if (throwOnError) throw StateError('Collection could not be loaded.');
    return [];
  }

  Future<List<dynamic>> getStyleRecommendations(String faceShape) async {
    final uri = Uri.parse(
      '$baseUrl/api/v1/styles/recommendations',
    ).replace(queryParameters: {'faceShape': faceShape});

    try {
      final response = await _sendWithRetry(
        'GET',
        uri,
        headers: {'X-Project-Key': projectKey},
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = jsonDecode(response.body);
        if (data is List) return data;
      }
      _log(
        'Style Recommendations Failed: ${response.statusCode} - ${response.body}',
      );
    } catch (e) {
      _log('Style Recommendations Error: $e');
    }

    return [];
  }

  Future<String?> uploadFile(
    File file,
    String path, {
    String contentType = 'image/jpeg',
  }) async {
    return _uploadFileWithAuth(file, path, contentType: contentType);
  }

  /// Browser-safe counterpart to [uploadFile].
  ///
  /// Flutter Web cannot turn an XFile into a dart:io File, so browser flows
  /// upload selected image bytes instead.
  Future<String?> uploadBytes(
    Uint8List bytes,
    String path, {
    required String filename,
    String contentType = 'image/jpeg',
    bool retried = false,
  }) async {
    var token = await AuthTokenStore.readAccessToken();
    if (token == null && !retried && await _refreshAccessToken()) {
      return uploadBytes(
        bytes,
        path,
        filename: filename,
        contentType: contentType,
        retried: true,
      );
    }
    if (token == null || bytes.isEmpty) {
      _log('Bedrock Upload Error: missing access token or image bytes.');
      return null;
    }

    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/api/v1/keshkart/upload/'),
      );
      request.headers.addAll({
        'Authorization': 'Bearer $token',
        'X-Project-Key': projectKey,
      });
      request.fields['project_key'] = projectKey;
      request.fields['path'] = path;
      request.fields['content_type'] = contentType;
      request.files.add(
        http.MultipartFile.fromBytes('file', bytes, filename: filename),
      );

      final response = await http.Response.fromStream(await request.send());
      if (response.statusCode == 401 &&
          !retried &&
          await _refreshAccessToken()) {
        return uploadBytes(
          bytes,
          path,
          filename: filename,
          contentType: contentType,
          retried: true,
        );
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        _log('Bedrock byte upload failed: ${response.statusCode}');
        return null;
      }

      final data = jsonDecode(response.body);
      final downloadUrl = data is Map ? data['download_url']?.toString() : null;
      if (downloadUrl == null || downloadUrl.isEmpty) return null;
      return await _verifyDownloadUrl(downloadUrl) ? downloadUrl : null;
    } catch (error) {
      _log('Bedrock byte upload error: $error');
      return null;
    }
  }

  Future<String?> _uploadFileWithAuth(
    File file,
    String path, {
    required String contentType,
    bool retried = false,
  }) async {
    var token = await AuthTokenStore.readAccessToken();
    final fileExists = await file.exists();
    final fileSize = fileExists ? await file.length() : -1;

    if (token == null) {
      if (!retried && await _refreshAccessToken()) {
        return _uploadFileWithAuth(
          file,
          path,
          contentType: contentType,
          retried: true,
        );
      }
      _log('Bedrock Upload Error: No access token found.');
      return null;
    }

    try {
      _log(
        '[KeshKartUpload] start path=$path contentType=$contentType '
        'file=${file.path} exists=$fileExists bytes=$fileSize',
      );
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/api/v1/keshkart/upload/'),
      );

      request.headers.addAll({
        'Authorization': 'Bearer $token',
        'X-Project-Key': projectKey,
      });
      request.fields['project_key'] = projectKey;
      request.fields['path'] = path;
      request.fields['content_type'] = contentType;
      request.files.add(await http.MultipartFile.fromPath('file', file.path));

      final streamed = await request.send();
      final response = await http.Response.fromStream(streamed);
      _log(
        '[KeshKartUpload] response status=${response.statusCode} body=${response.body}',
      );

      if (response.statusCode == 401 && !retried) {
        final refreshed = await _refreshAccessToken();
        if (refreshed) {
          return _uploadFileWithAuth(
            file,
            path,
            contentType: contentType,
            retried: true,
          );
        }
      }

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = jsonDecode(response.body);
        final downloadUrl = data['download_url'] as String?;
        if (downloadUrl == null || downloadUrl.isEmpty) {
          _log('Bedrock Upload Failed: response missing download_url');
          return null;
        }
        final isReadable = await _verifyDownloadUrl(downloadUrl);
        if (!isReadable) {
          _log('Bedrock Upload Failed: uploaded file is not readable.');
          return null;
        }
        _log(
          '[KeshKartUpload] success path=$path url=${_safeLogUrl(downloadUrl)}',
        );
        return downloadUrl;
      }

      _log(
        'Bedrock Upload Failed: ${response.statusCode} - ${response.body}',
      );
    } catch (e) {
      _log('Bedrock Upload Error: $e');
    }

    return null;
  }

  Future<bool> _verifyDownloadUrl(String downloadUrl) async {
    try {
      final response = await http
          .get(Uri.parse(downloadUrl))
          .timeout(requestTimeout);
      _log(
        '[KeshKartUpload] verify status=${response.statusCode} '
        'url=${_safeLogUrl(downloadUrl)} bytes=${response.bodyBytes.length}',
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return true;
      }
      _log(
        'Bedrock Upload Verify Failed: ${response.statusCode} - ${response.body}',
      );
    } catch (e) {
      _log('Bedrock Upload Verify Error: $e');
    }
    return false;
  }

  Future<String?> getDownloadUrl(String pathOrUrl) async {
    return _getDownloadUrlWithAuth(pathOrUrl);
  }

  Future<String?> _getDownloadUrlWithAuth(
    String pathOrUrl, {
    bool retried = false,
  }) async {
    final storagePath = _storagePathFromUrl(pathOrUrl);
    if (storagePath == null || storagePath.isEmpty) return null;

    var token = await AuthTokenStore.readAccessToken();

    if (token == null) {
      if (!retried && await _refreshAccessToken()) {
        return _getDownloadUrlWithAuth(pathOrUrl, retried: true);
      }
      _log('Bedrock Download URL Error: No access token found.');
      return null;
    }

    final uri = Uri.parse(
      '$baseUrl/api/v1/storage/download-url/',
    ).replace(queryParameters: {'project_id': projectId, 'path': storagePath});

    try {
      final response = await http
          .get(
            uri,
            headers: {
              'Authorization': 'Bearer $token',
              'X-Project-Key': projectKey,
            },
          )
          .timeout(requestTimeout);

      if (response.statusCode == 401 && !retried) {
        final refreshed = await _refreshAccessToken();
        if (refreshed) {
          return _getDownloadUrlWithAuth(pathOrUrl, retried: true);
        }
      }

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final data = jsonDecode(response.body);
        return data['download_url'] as String?;
      }

      _log(
        'Bedrock Download URL Failed: ${response.statusCode} - ${response.body}',
      );
    } catch (e) {
      _log('Bedrock Download URL Error: $e');
    }

    return null;
  }

  Future<Map<String, dynamic>?> getShopVerification() async {
    return await _authenticatedRequest('GET', 'keshkart/shop-verification')
        as Map<String, dynamic>?;
  }

  /// Returns a short-lived storefront image URL after the barber is approved.
  /// Verification evidence itself remains private in storage.
  Future<String?> getApprovedShopPhotoUrl(String barberId) async {
    try {
      final response = await _authenticatedRequest(
        'GET',
        'keshkart/barbers/$barberId/approved-photo',
      );
      return response is Map ? response['download_url']?.toString() : null;
    } catch (_) {
      return null;
    }
  }

  /// Converts a customer-approved GPS position into a display city without
  /// exposing the Google geocoding key to the Flutter web bundle.
  Future<String?> resolveKeshKartCity({
    required double latitude,
    required double longitude,
  }) async {
    final response = await _authenticatedRequest(
      'POST',
      'keshkart/location/city',
      body: {'project_key': projectKey, 'lat': latitude, 'lng': longitude},
    );
    final city = response is Map ? response['city']?.toString().trim() : '';
    return city == null || city.isEmpty ? null : city;
  }

  Future<Map<String, dynamic>?> submitShopVerification({
    required String photoUrl,
    required String photoPath,
    required double latitude,
    required double longitude,
    double? accuracyMeters,
  }) async {
    return await _authenticatedRequest(
          'POST',
          'keshkart/shop-verification',
          body: {
            'project_key': projectKey,
            'photo_url': photoUrl,
            'photo_path': photoPath,
            'lat': latitude,
            'lng': longitude,
            'accuracy_meters': accuracyMeters,
            'captured_at': DateTime.now().toIso8601String(),
          },
        )
        as Map<String, dynamic>?;
  }

  Future<List<Map<String, dynamic>>> getKeshKartSubscriptionPlans() async {
    // Plans are intentionally public. Avoid attaching a stale account token or
    // project header to this read-only catalog request, which keeps the browser
    // request independent from the signed-in session.
    final response = await _publicRequest('GET', 'payments/keshkart/plans');
    if (response is! Map<String, dynamic>) return [];
    final plans = response['plans'];
    if (plans is! List) return [];
    return plans
        .whereType<Map>()
        .map((plan) => Map<String, dynamic>.from(plan))
        .toList();
  }

  Future<Map<String, dynamic>?> getKeshKartSubscription() async {
    return await _authenticatedRequest('GET', 'payments/subscription/current')
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> barberAnalytics({
    int days = 30,
    int page = 1,
    String search = '',
    String segment = '',
  }) async {
    final uri = Uri.parse('$baseUrl/api/v1/keshkart/barber/analytics/').replace(
      queryParameters: {
        'days': '$days',
        'page': '$page',
        'search': search,
        'segment': segment,
      },
    );
    return await _authenticatedRequest(
          'GET',
          uri.toString(),
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> quoteKeshKartSubscription(
    String plan,
    String coupon,
  ) async {
    return await _authenticatedRequest(
          'POST',
          'payments/keshkart/quote',
          body: {'plan': plan, 'coupon': coupon},
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> keshKartSeats({
    Map<String, dynamic>? changes,
  }) async {
    return await _authenticatedRequest(
          changes == null ? 'GET' : 'POST',
          'payments/keshkart/seats',
          body: changes,
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> keshKartBookableSeats(String barberId) async {
    return await _authenticatedRequest(
          'GET',
          'payments/keshkart/barbers/$barberId/seats',
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> keshKartStaff({
    Map<String, dynamic>? changes,
  }) async {
    return await _authenticatedRequest(
          changes == null ? 'GET' : 'POST',
          'payments/keshkart/staff',
          body: changes,
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> keshKartAvailability({
    Map<String, dynamic>? changes,
  }) async {
    return await _authenticatedRequest(
          changes == null ? 'GET' : 'POST',
          'payments/keshkart/availability',
          body: changes,
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> keshKartPublicAvailability(
    String barberId, {
    required String date,
  }) async {
    return await _authenticatedRequest(
          'GET',
          'payments/keshkart/barbers/$barberId/availability?date=$date',
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> keshKartWalkIns({
    Map<String, dynamic>? changes,
  }) async {
    return await _authenticatedRequest(
          changes == null ? 'GET' : 'POST',
          'payments/keshkart/walk-ins',
          body: changes,
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> keshKartPromotions({
    Map<String, dynamic>? changes,
  }) async {
    return await _authenticatedRequest(
          changes == null ? 'GET' : 'POST',
          'payments/keshkart/promotions',
          body: changes,
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> keshKartPublicPromotions(
    String barberId,
  ) async {
    return await _authenticatedRequest(
          'GET',
          'payments/keshkart/barbers/$barberId/promotions',
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> keshKartDiscoverPromotions(
    Iterable<String> barberIds,
  ) async {
    final ids = barberIds
        .map((id) => id.trim())
        .where((id) => id.isNotEmpty)
        .toSet()
        .take(24)
        .toList(growable: false);
    if (ids.isEmpty) return const {'offers': <String, dynamic>{}};
    final query = Uri(queryParameters: {'barber_ids': ids.join(',')}).query;
    return await _authenticatedRequest(
          'GET',
          'payments/keshkart/discover-promotions?$query',
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> keshKartWalkInStatus(String barberId) async {
    return await _authenticatedRequest(
          'GET',
          'payments/keshkart/barbers/$barberId/walk-in-status',
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> recordKeshKartAppointmentSale(
    String appointmentId,
    int amountPaise,
  ) async {
    return await _authenticatedRequest(
          'POST',
          'payments/keshkart/appointment-settlement',
          body: {'appointment_id': appointmentId, 'amount_paise': amountPaise},
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> createKeshKartRazorpayOrder(
    String planCode, {
    required Map<String, dynamic> quote,
  }) async {
    return await _authenticatedRequest(
          'POST',
          'payments/keshkart/razorpay/create-order',
          body: {
            'plan': planCode,
            'coupon': quote['coupon'],
            'quote_token': quote['quote_token'],
            'terms_accepted': true,
            'terms_version': quote['terms_version'],
          },
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> verifyKeshKartRazorpayPayment({
    required String subscriptionId,
    required String paymentId,
    required String orderId,
    required String signature,
  }) async {
    return await _authenticatedRequest(
          'POST',
          'payments/keshkart/razorpay/verify-payment',
          body: {
            'subscription_id': subscriptionId,
            'razorpay_payment_id': paymentId,
            'razorpay_order_id': orderId,
            'razorpay_signature': signature,
          },
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> issueAppointmentReceipt(
    String appointmentId,
  ) async {
    return await _authenticatedRequest(
          'POST',
          'keshkart/appointment-receipt',
          body: {'appointmentId': appointmentId},
        )
        as Map<String, dynamic>?;
  }

  Future<Map<String, dynamic>?> checkInWithReceipt(
    String receiptPayload,
  ) async {
    return await _authenticatedRequest(
          'POST',
          'keshkart/check-in',
          body: {'receiptToken': receiptPayload},
          preserveError: true,
        )
        as Map<String, dynamic>?;
  }

  Future<String?> createRealtimeTicket() async {
    final response = await _authenticatedRequest(
      'POST',
      'auth/realtime-ticket',
    );
    if (response is! Map) return null;
    final ticket = response['ticket']?.toString();
    return ticket == null || ticket.isEmpty ? null : ticket;
  }

  Future<dynamic> _authenticatedRequest(
    String method,
    String path, {
    Map<String, dynamic>? body,
    bool retried = false,
    String? mutationId,
    bool preserveError = false,
  }) async {
    final token = await AuthTokenStore.readAccessToken();

    if (token == null) {
      // Web sessions deliberately keep no bearer token in browser storage.
      // On a reload, obtain a short-lived access token from the Secure,
      // HttpOnly refresh cookie before making the protected request.
      if (!retried && await _refreshAccessToken()) {
        return _authenticatedRequest(
          method,
          path,
          body: body,
          retried: true,
          mutationId: mutationId,
          preserveError: preserveError,
        );
      }
      _log('Bedrock Error: No access token found. Please login first.');
      return null;
    }

    final effectiveMutationId =
        mutationId ??
        ((method == 'POST' || method == 'PATCH') ? _newMutationId() : null);

    final headers = _webClientHeaders({
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
      'X-Project-Key': projectKey,
    });
    if (effectiveMutationId != null) {
      headers['X-Mutation-ID'] = effectiveMutationId;
    }

    final uri = _apiUri(path);

    try {
      final response = await _sendWithRetry(
        method,
        uri,
        headers: headers,
        body: body,
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return jsonDecode(response.body);
      } else if (response.statusCode == 401 && !retried) {
        final refreshed = await _refreshAccessToken();
        if (refreshed) {
          return _authenticatedRequest(
            method,
            path,
            body: body,
            retried: true,
            mutationId: effectiveMutationId,
            preserveError: preserveError,
          );
        }
        if (preserveError) {
          return {'error': 'Your session has expired. Please sign in again.'};
        }
      } else {
        if (preserveError) {
          try {
            final data = jsonDecode(response.body);
            if (data is Map) {
              return {
                'error':
                    data['error'] ??
                    data['detail'] ??
                    'Request failed. Please try again.',
              };
            }
          } on FormatException {
            _log(
              'Bedrock Request Failed ($method $path): ${response.statusCode} returned non-JSON data.',
            );
            return {
              'error':
                  'The service returned an unexpected response. Please try again later.',
            };
          }
        }
        _log(
          'Bedrock Request Failed ($method $path): ${response.statusCode} - ${response.body}',
        );
        return null;
      }
    } catch (e) {
      _log('Bedrock Request Error ($method $path): $e');
      if (preserveError) {
        return {
          'error':
              'Unable to reach the check-in service. Check your connection and try again.',
        };
      }
      return null;
    }
  }

  /// Builds a versioned API URL without treating a query string as part of the
  /// path.  In particular, public availability uses `?date=YYYY-MM-DD`; the
  /// trailing slash must appear before that query, not after it.
  Uri _apiUri(String path) {
    final requested = Uri.parse(path);
    if (requested.hasScheme) return requested;

    final cleanPath = requested.path.replaceAll(RegExp(r'^/+|/+$'), '');
    return Uri.parse(
      '$baseUrl/api/v1/$cleanPath/',
    ).replace(query: requested.hasQuery ? requested.query : null);
  }

  Future<bool> _refreshAccessToken() async {
    final activeRefresh = _refreshInFlight;
    if (activeRefresh != null) return activeRefresh;

    final refresh = _refreshAccessTokenOnce();
    _refreshInFlight = refresh;
    refresh.whenComplete(() {
      if (identical(_refreshInFlight, refresh)) {
        _refreshInFlight = null;
      }
    });
    return refresh;
  }

  Future<bool> _refreshAccessTokenOnce() async {
    final refreshToken = await AuthTokenStore.readRefreshToken();

    try {
      final response = await _sendWithRetry(
        'POST',
        Uri.parse('$baseUrl/api/v1/auth/refresh/'),
        headers: _webClientHeaders({'Content-Type': 'application/json'}),
        body:
            refreshToken == null || refreshToken.isEmpty
                ? null
                : {'refresh_token': refreshToken},
      );
      _log('Bedrock Token Refresh: status=${response.statusCode}');
      if (response.statusCode < 200 || response.statusCode >= 300) {
        _log('Bedrock Token Refresh Failed: ${response.body}');
        return false;
      }

      final data = jsonDecode(response.body);
      final accessToken = data['access_token'];
      final newRefreshToken = data['refresh_token'];
      if (accessToken == null) return false;

      await AuthTokenStore.writeTokens(
        accessToken: accessToken.toString(),
        refreshToken: newRefreshToken?.toString(),
      );
      return true;
    } catch (e) {
      _log('Bedrock Token Refresh Error: $e');
      return false;
    }
  }

  /// Restores an authenticated session after a browser reload. Native apps
  /// read their token from encrypted storage; the web portal refreshes from
  /// its HttpOnly cookie without exposing the refresh token to JavaScript.
  Future<bool> restoreSession() async {
    if (await AuthTokenStore.readAccessToken() != null) return true;
    return _refreshAccessToken();
  }

  /// Refreshes the active access token using the stored or cookie refresh token.
  Future<bool> refreshAccessToken() => _refreshAccessToken();

  Future<dynamic> _publicRequest(
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final uri = Uri.parse('$baseUrl/api/v1/$path/');
    final headers = _webClientHeaders({'Content-Type': 'application/json'});

    try {
      final response = await _sendWithRetry(
        method,
        uri,
        headers: headers,
        body: body,
      );
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return jsonDecode(response.body);
      }
      _log(
        'Bedrock Public Request Failed ($method $path): ${response.statusCode} - ${response.body}',
      );
      return null;
    } catch (e) {
      _log('Bedrock Public Request Error ($method $path): $e');
      return null;
    }
  }

  Future<http.Response> _sendWithRetry(
    String method,
    Uri uri, {
    required Map<String, String> headers,
    Map<String, dynamic>? body,
  }) async {
    final effectiveHeaders = Map<String, String>.from(headers);
    if ((method == 'POST' ||
            method == 'PATCH' ||
            method == 'PUT' ||
            method == 'DELETE') &&
        !effectiveHeaders.containsKey('X-Mutation-ID')) {
      effectiveHeaders['X-Mutation-ID'] = _newMutationId();
    }

    Object? lastError;
    for (var attempt = 0; attempt < 3; attempt++) {
      try {
        final encodedBody = body == null ? null : jsonEncode(body);
        switch (method) {
          case 'POST':
            return await _credentialClient
                .post(uri, headers: effectiveHeaders, body: encodedBody)
                .timeout(requestTimeout);
          case 'PATCH':
            return await _credentialClient
                .patch(uri, headers: effectiveHeaders, body: encodedBody)
                .timeout(requestTimeout);
          case 'GET':
          case 'GET_RAW':
            return await _credentialClient
                .get(uri, headers: effectiveHeaders)
                .timeout(requestTimeout);
          default:
            throw Exception('Unsupported method: $method');
        }
      } catch (e) {
        lastError = e;
        if (attempt == 2) break;
        await Future.delayed(Duration(milliseconds: 350 * (attempt + 1)));
      }
    }
    throw Exception(lastError ?? 'Request failed');
  }

  String? _storagePathFromUrl(String pathOrUrl) {
    final value = pathOrUrl.trim();
    if (value.isEmpty || value.startsWith('shimmer_')) return null;
    final uri = Uri.tryParse(value);
    if (uri == null || !uri.hasScheme) return value;

    final segments = uri.pathSegments;
    final bucketIndex = segments.indexOf('bucket');
    if (bucketIndex == -1 || segments.length <= bucketIndex + 2) {
      return null;
    }

    return segments.skip(bucketIndex + 2).join('/');
  }

  String _safeLogUrl(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return url;
    final expires = uri.queryParameters['expires'];
    final signature = uri.queryParameters['signature'];
    final safeQuery = <String, String>{};
    if (expires != null) safeQuery['expires'] = expires;
    if (signature != null) {
      safeQuery['signature'] =
          signature.length <= 8 ? signature : '${signature.substring(0, 8)}...';
    }
    return uri.replace(queryParameters: safeQuery).toString();
  }

  static Map<String, String> _webClientHeaders(Map<String, String> headers) {
    if (!kIsWeb) return headers;
    return {...headers, 'X-KeshKart-Web-Client': '1'};
  }
}
