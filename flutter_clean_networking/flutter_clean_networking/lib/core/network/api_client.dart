import 'dart:async';
import 'dart:convert';
import 'dart:io' show SocketException; // remove this line + its catch for Flutter web

import 'package:http/http.dart' as http;

import '../error/exceptions.dart';

/// Thin wrapper around package:http.
/// Responsibilities: build URLs, encode/decode JSON, apply a timeout and
/// translate every failure into an [AppException].
class ApiClient {
  ApiClient({
    required http.Client client,
    required String baseUrl,
    Duration timeout = const Duration(seconds: 20),
  })  : _client = client,
        _baseUrl = baseUrl,
        _timeout = timeout;

  final http.Client _client;
  final String _baseUrl;
  final Duration _timeout;

  static const _jsonHeaders = {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };

  Future<dynamic> get(String path, {Map<String, dynamic>? query}) =>
      _send(() => _client.get(_uri(path, query), headers: _jsonHeaders));

  Future<dynamic> post(String path, {Object? body}) => _send(() =>
      _client.post(_uri(path), headers: _jsonHeaders, body: _encode(body)));

  Future<dynamic> put(String path, {Object? body}) => _send(() =>
      _client.put(_uri(path), headers: _jsonHeaders, body: _encode(body)));

  Future<dynamic> patch(String path, {Object? body}) => _send(() =>
      _client.patch(_uri(path), headers: _jsonHeaders, body: _encode(body)));

  Future<dynamic> delete(String path, {Object? body}) => _send(() =>
      _client.delete(_uri(path), headers: _jsonHeaders, body: _encode(body)));

  // ---------------------------------------------------------------------------

  Uri _uri(String path, [Map<String, dynamic>? query]) {
    final uri = Uri.parse('$_baseUrl$path');
    if (query == null || query.isEmpty) return uri;
    return uri.replace(
      queryParameters: query.map((k, v) => MapEntry(k, v.toString())),
    );
  }

  String? _encode(Object? body) => body == null ? null : jsonEncode(body);

  Future<dynamic> _send(Future<http.Response> Function() request) async {
    try {
      final response = await request().timeout(_timeout);
      return _handleResponse(response);
    } on AppException {
      rethrow;
    } on TimeoutException {
      throw const RequestTimeoutException();
    } on SocketException {
      throw const NetworkException();
    } on http.ClientException {
      throw const NetworkException();
    } on FormatException {
      throw const ParsingException();
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }

  dynamic _handleResponse(http.Response response) {
    final code = response.statusCode;

    if (code >= 200 && code < 300) {
      if (response.bodyBytes.isEmpty) return null;
      try {
        return jsonDecode(utf8.decode(response.bodyBytes));
      } on FormatException {
        throw const ParsingException();
      }
    }

    if (code == 401) throw const UnauthorizedException();
    throw ServerException(_extractMessage(response) ?? 'Server error',
        statusCode: code);
  }

  /// Adjust to your backend's error body shape.
  String? _extractMessage(http.Response response) {
    try {
      final data = jsonDecode(utf8.decode(response.bodyBytes));
      if (data is Map<String, dynamic>) {
        return (data['message'] ?? data['error'])?.toString();
      }
    } catch (_) {}
    return null;
  }
}
