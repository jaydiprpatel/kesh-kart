// This conditional-imported adapter is compiled only for Flutter Web.
// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use

import 'dart:html' as html;

const _accessTokenKey = 'keshkart.session.access_token';

String? readSessionAccessToken() => html.window.sessionStorage[_accessTokenKey];

void writeSessionAccessToken(String token) {
  html.window.sessionStorage[_accessTokenKey] = token;
}

void clearSessionAccessToken() {
  html.window.sessionStorage.remove(_accessTokenKey);
}
