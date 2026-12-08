import '../error/exceptions.dart';
import '../error/failures.dart';

/// Lightweight Either<Failure, T> (no extra package needed).
sealed class Result<T> {
  const Result();

  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
  }) =>
      switch (this) {
        Success<T> s => success(s.data),
        Err<T> e => failure(e.failure),
      };

  Result<R> map<R>(R Function(T data) transform) => switch (this) {
        Success<T> s => Success(transform(s.data)),
        Err<T> e => Err(e.failure),
      };
}

final class Success<T> extends Result<T> {
  const Success(this.data);
  final T data;
}

final class Err<T> extends Result<T> {
  const Err(this.failure);
  final Failure failure;
}

/// Runs [body], converting any thrown exception into an [Err].
/// Used by repository implementations so they stay tiny.
Future<Result<T>> guard<T>(Future<T> Function() body) async {
  try {
    return Success(await body());
  } on AppException catch (e) {
    return Err(e.toFailure());
  } on TypeError catch (_) {
    return const Err(ParsingFailure('Unexpected response format'));
  } on FormatException catch (_) {
    return const Err(ParsingFailure('Unexpected response format'));
  } catch (e) {
    return Err(UnknownFailure(e.toString()));
  }
}
