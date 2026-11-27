import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'web_session_token.dart';

/// Keeps credentials out of SharedPreferences.
///
/// Browser refresh tokens are deliberately never persisted in JavaScript
/// storage. The API supplies a Secure, HttpOnly cookie for that purpose.
class AuthTokenStore {
  static const _accessKey = 'bedrock_token';
  static const _refreshKey = 'bedrock_refresh_token';
  static const _secureStorage = FlutterSecureStorage();

  static String? _webAccessToken;
  static String? _legacyWebRefreshToken;

  static Future<String?> readAccessToken() async {
    if (kIsWeb) {
      if (_webAccessToken != null) return _webAccessToken;
      _webAccessToken = readSessionAccessToken();
      if (_webAccessToken != null && _webAccessToken!.isNotEmpty) {
        return _webAccessToken;
      }
      final prefs = await SharedPreferences.getInstance();
      // One-time migration: move the old token from persistent browser storage
      // into this tab's session storage, then remove the persistent copy.
      // A long-lived refresh token is never exposed to browser JavaScript.
      _webAccessToken = prefs.getString(_accessKey);
      _legacyWebRefreshToken = prefs.getString(_refreshKey);
      await prefs.remove(_accessKey);
      await prefs.remove(_refreshKey);
      if (_webAccessToken != null && _webAccessToken!.isNotEmpty) {
        writeSessionAccessToken(_webAccessToken!);
      }
      return _webAccessToken;
    }
    return _secureStorage.read(key: _accessKey);
  }

  static Future<String?> readRefreshToken() async {
    if (kIsWeb) {
      await readAccessToken();
      final token = _legacyWebRefreshToken;
      _legacyWebRefreshToken = null;
      return token;
    }
    return _secureStorage.read(key: _refreshKey);
  }

  static Future<void> writeTokens({
    required String accessToken,
    String? refreshToken,
  }) async {
    if (kIsWeb) {
      _webAccessToken = accessToken;
      _legacyWebRefreshToken = null;
      writeSessionAccessToken(accessToken);
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_accessKey);
      await prefs.remove(_refreshKey);
      return;
    }
    await _secureStorage.write(key: _accessKey, value: accessToken);
    if (refreshToken != null && refreshToken.isNotEmpty) {
      await _secureStorage.write(key: _refreshKey, value: refreshToken);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_accessKey);
    await prefs.remove(_refreshKey);
  }

  static Future<void> clear() async {
    _webAccessToken = null;
    _legacyWebRefreshToken = null;
    if (kIsWeb) clearSessionAccessToken();
    if (!kIsWeb) {
      await _secureStorage.delete(key: _accessKey);
      await _secureStorage.delete(key: _refreshKey);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_accessKey);
    await prefs.remove(_refreshKey);
  }
}
