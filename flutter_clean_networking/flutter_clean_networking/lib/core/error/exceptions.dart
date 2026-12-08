/// Thrown by the DATA layer (ApiClient / data sources).
/// Never leaves the data layer: repositories convert them to [Failure]s.
sealed class AppException implements Exception {
  const AppException(this.message);
  final String message;

  @override
  String toString() => '$runtimeType: $message';
}

class NetworkException extends AppException {
  const NetworkException([super.message = 'No internet connection']);
}

class RequestTimeoutException extends AppException {
  const RequestTimeoutException([super.message = 'The request timed out']);
}

class UnauthorizedException extends AppException {
  const UnauthorizedException([super.message = 'Unauthorized']);
}

class ServerException extends AppException {
  const ServerException(super.message, {this.statusCode});
  final int? statusCode;
}

class ParsingException extends AppException {
  const ParsingException([super.message = 'Unexpected response format']);
}

class UnknownException extends AppException {
  const UnknownException([super.message = 'Something went wrong']);
}
