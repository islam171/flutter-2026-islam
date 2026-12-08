import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'auth_http_client.dart';
import 'logging_http_client.dart';

abstract final class HttpClientFactory {
  /// Builds the decorated client: Auth( Logging( http.Client ) ).
  static http.Client create({required TokenProvider tokenProvider}) {
    http.Client client = http.Client();
    if (kDebugMode) client = LoggingHttpClient(client);
    return AuthHttpClient(client, tokenProvider);
  }
}
