/// A generic Result class to handle Success and Failure states.
/// This avoids using 3rd party libraries like dartz or fpdart.
sealed class Result<T, E extends Exception> {
  const Result();

  R fold<R>(R Function(E error) onFailure, R Function(T data) onSuccess);
}

class Success<T, E extends Exception> extends Result<T, E> {
  const Success(this.data);
  final T data;

  @override
  R fold<R>(R Function(E error) onFailure, R Function(T data) onSuccess) {
    return onSuccess(data);
  }
}

class Failure<T, E extends Exception> extends Result<T, E> {
  const Failure(this.error);
  final E error;

  @override
  R fold<R>(R Function(E error) onFailure, R Function(T data) onSuccess) {
    return onFailure(error);
  }
}
