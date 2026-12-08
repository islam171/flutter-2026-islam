import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// Debug-only request/response logger (another decorator).
class LoggingHttpClient extends http.BaseClient {
  LoggingHttpClient(this._inner);
  final http.Client _inner;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final watch = Stopwatch()..start();
    debugPrint('--> ${request.method} ${request.url}');
    try {
      final response = await _inner.send(request);
      debugPrint(
          '<-- ${response.statusCode} ${request.url} (${watch.elapsedMilliseconds}ms)');
      return response;
    } catch (e) {
      debugPrint('<-- ERROR ${request.url}: $e');
      rethrow;
    }
  }

  @override
  void close() => _inner.close();
}
