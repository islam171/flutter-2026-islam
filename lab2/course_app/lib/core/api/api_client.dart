import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:io';

import 'package:course_app/core/api/api_exception.dart';
import 'package:course_app/core/storage/secure_store.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  ApiClient(
    this._client, {
    required this.host,
    required this.store,
    this.timeout = const Duration(seconds: 10),
  });

  final http.Client _client;
  final String host;
  final SecureStore store;
  final Duration timeout;

  Future<Map<String, String>> _headers({bool includeJsonBody = false}) async {
    final token = await store.readToken();
    return <String, String>{
      'Accept': 'application/json',
      if (includeJsonBody) 'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  Future<dynamic> getJson(
    String path, {
    Map<String, String>? queryParameters,
    String? overrideHost,
  }) async {
    final uri = Uri.https(overrideHost ?? host, path, queryParameters);
    final res = await _send(
      method: 'GET',
      uri: uri,
      request: () async => _client.get(uri, headers: await _headers()),
    );
    _checkStatus(res);
    return _decodeBody(res.body);
  }

  Future<dynamic> postJson(
    String path,
    Map<String, dynamic> body, {
    String? overrideHost,
    Set<int> acceptedStatuses = const {200, 201},
  }) async {
    final uri = Uri.https(overrideHost ?? host, path);
    final encoded = jsonEncode(body);
    final res = await _send(
      method: 'POST',
      uri: uri,
      request: () async => _client.post(
        uri,
        headers: await _headers(includeJsonBody: true),
        body: encoded,
      ),
    );
    _checkStatus(res, acceptedStatuses: acceptedStatuses);
    if (res.body.trim().isEmpty) return null;
    return _decodeBody(res.body);
  }

  Future<dynamic> putJson(
    String path,
    Map<String, dynamic> body, {
    String? overrideHost,
    Set<int> acceptedStatuses = const {200},
  }) async {
    final uri = Uri.https(overrideHost ?? host, path);
    final encoded = jsonEncode(body);
    final res = await _send(
      method: 'PUT',
      uri: uri,
      request: () async => _client.put(
        uri,
        headers: await _headers(includeJsonBody: true),
        body: encoded,
      ),
    );
    _checkStatus(res, acceptedStatuses: acceptedStatuses);
    if (res.body.trim().isEmpty) return null;
    return _decodeBody(res.body);
  }

  Future<void> deletePath(
    String path, {
    String? overrideHost,
    Set<int> acceptedStatuses = const {200, 204},
  }) async {
    final uri = Uri.https(overrideHost ?? host, path);
    final res = await _send(
      method: 'DELETE',
      uri: uri,
      request: () async => _client.delete(uri, headers: await _headers()),
    );
    _checkStatus(res, acceptedStatuses: acceptedStatuses);
  }

  Future<http.Response> _send({
    required String method,
    required Uri uri,
    required Future<http.Response> Function() request,
  }) async {
    final stopwatch = Stopwatch()..start();
    try {
      final response = await request().timeout(timeout);
      stopwatch.stop();
      if (kDebugMode) {
        developer.log(
          '$method ${uri.path} -> ${response.statusCode} (${stopwatch.elapsedMilliseconds}ms)',
          name: 'api',
        );
      }
      return response;
    } on SocketException {
      stopwatch.stop();
      if (kDebugMode) {
        developer.log(
          '$method ${uri.path} -> SocketException (${stopwatch.elapsedMilliseconds}ms)',
          name: 'api',
        );
      }
      throw const NoConnectionException();
    } on TimeoutException {
      stopwatch.stop();
      if (kDebugMode) {
        developer.log(
          '$method ${uri.path} -> TimeoutException (${stopwatch.elapsedMilliseconds}ms)',
          name: 'api',
        );
      }
      throw const NoConnectionException('Request timed out');
    }
  }

  void _checkStatus(
    http.Response response, {
    Set<int> acceptedStatuses = const {200},
  }) {
    final code = response.statusCode;
    if (acceptedStatuses.contains(code)) return;
    if (code == 401) throw const UnauthorizedException();
    if (code == 404) throw const NotFoundException();
    if (code >= 500) throw ServerException(code);
    throw ServerException(code, 'Request failed with status $code');
  }

  dynamic _decodeBody(String body) {
    try {
      return jsonDecode(body);
    } on FormatException {
      throw const BadResponseException('Malformed JSON payload');
    }
  }
}
