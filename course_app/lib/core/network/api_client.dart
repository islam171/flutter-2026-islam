import 'dart:async';
import 'dart:convert';
import 'dart:developer' as develop;
import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import 'api_exception.dart';

class ApiClient {
  ApiClient(this._client, {required this.host, required this.storage});

  factory ApiClient.live({String host = 'jsonplaceholder.typicode.com'}) =>
      ApiClient(http.Client(), host: host, storage: FlutterSecureStorage());

  final http.Client _client;
  final String host;
  final FlutterSecureStorage storage;

  Future<Map<String, String>> get _headers async => {
    'Accept': 'application/json',
    if (await storage.read(key: 'token') case final t?)
      'Authorization': 'Bearer $t',
  };

  Future<dynamic> get(Uri uri) async {
    final res = await _client.get(uri, headers: await _headers);

    develop.log(
      "method: get, path: , status ${res.statusCode}",
      name: 'api',
      time: DateTime.now(),
    );

    if (res.statusCode != 200) {
      throw HttpException('Get  -> ${res.statusCode}');
    }

    return res;
  }

  Future<http.Response> post(Uri uri, {required String body}) async {
    final res = await _send(
      () async => await _client.post(uri, body: body, headers: await _headers),
    );
    develop.log(
      "method: post, path: , status ${res.statusCode}",
      name: 'api',
      time: DateTime.now(),
    );
    return res;
  }

  Future<dynamic> _send(Future<http.Response> Function() call) async {
    try {
      return await call().timeout(const Duration(seconds: 10));
    } on SocketException {
      throw NoConnectionException();
    } on TimeoutException {
      throw NoConnectionException();
    }
  }

  void _check(http.Response r) {
    if (r.statusCode == 401) throw UnauthorizedException();
    if (r.statusCode == 404) throw NotFoundException();
    if (r.statusCode >= 500) throw ServerException(r.statusCode);
  }

  dynamic decode(http.Response r) {
    try {
      return jsonDecode(utf8.decode(r.bodyBytes));
    } on FormatException catch (e) {
      throw BadResponseException('not JSON: ${e.message}');
    }
  }
}
