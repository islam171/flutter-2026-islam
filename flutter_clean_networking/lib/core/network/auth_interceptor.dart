import 'package:dio/dio.dart';

typedef TokenProvider = Future<String?> Function();

/// Adds the Bearer token to every request (if one exists).
/// Add refresh-token logic in [onError] when you need it.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._getToken);
  final TokenProvider _getToken;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _getToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
