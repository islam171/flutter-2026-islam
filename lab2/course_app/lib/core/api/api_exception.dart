sealed class ApiException implements Exception {
  const ApiException(this.message);
  final String message;
}

class NoConnectionException extends ApiException {
  const NoConnectionException([super.message = 'No network connection']);
}

class UnauthorizedException extends ApiException {
  const UnauthorizedException([super.message = 'Unauthorized request']);
}

class NotFoundException extends ApiException {
  const NotFoundException([super.message = 'Resource not found']);
}

class ServerException extends ApiException {
  const ServerException(this.statusCode, [String? message])
      : super(message ?? 'Server error ($statusCode)');
  final int statusCode;
}

class BadResponseException extends ApiException {
  const BadResponseException([super.message = 'Invalid response format']);
}
