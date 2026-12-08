class Failure{
  const Failure(this.message);

  final String message;
}

sealed class Result<T> {
  const Result();
}

class Success<T> extends Result<T>{
  const Success(this.data);

  final T data;
}

class Err<T> extends Result<T>{
  const Err(this.failure);

  final Failure failure;
}