sealed class ApiException implements Exception {}
class NoConnectionException extends ApiException {}
class ServerException extends ApiException {
  ServerException(this.status); final int status;
}
class NotFoundException extends ApiException {}
class UnauthorizedException extends ApiException {}
class BadResponseException extends ApiException {
  new(String s);
}
