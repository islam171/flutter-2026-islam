import 'package:http/http.dart' as http;

typedef TokenProvider = Future<String?> Function();

/// package:http has no interceptors, so we use the decorator pattern:
/// a client that wraps another client and adds the Bearer token to every request.
/// Add refresh-token logic here when you need it (retry on 401).
class AuthHttpClient extends http.BaseClient {
  AuthHttpClient(this._inner, this._getToken);

  final http.Client _inner;
  final TokenProvider _getToken;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    final token = await _getToken();
    if (token != null && token.isNotEmpty) {
      request.headers['Authorization'] = 'Bearer $token';
    }
    return _inner.send(request);
  }

  @override
  void close() => _inner.close();
}
