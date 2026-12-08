import '../result/result.dart';

/// Base contract for every use case. [P] = params, [T] = return type.
abstract interface class UseCase<T, P> {
  Future<Result<T>> call(P params);
}

/// Use when a use case needs no input.
final class NoParams {
  const NoParams();
}
