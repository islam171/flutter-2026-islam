import 'package:equatable/equatable.dart';

import 'exceptions.dart';

/// What the DOMAIN / PRESENTATION layers see. Plain, UI-friendly errors.
sealed class Failure extends Equatable {
  const Failure(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

class TimeoutFailure extends Failure {
  const TimeoutFailure(super.message);
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure(super.message);
}

class ServerFailure extends Failure {
  const ServerFailure(super.message, {this.statusCode});
  final int? statusCode;

  @override
  List<Object?> get props => [message, statusCode];
}

class ParsingFailure extends Failure {
  const ParsingFailure(super.message);
}

class UnknownFailure extends Failure {
  const UnknownFailure(super.message);
}

extension AppExceptionX on AppException {
  Failure toFailure() => switch (this) {
        NetworkException e => NetworkFailure(e.message),
        RequestTimeoutException e => TimeoutFailure(e.message),
        UnauthorizedException e => UnauthorizedFailure(e.message),
        ServerException e => ServerFailure(e.message, statusCode: e.statusCode),
        ParsingException e => ParsingFailure(e.message),
        UnknownException e => UnknownFailure(e.message),
      };
}
