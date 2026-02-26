sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is FailureResult<T>;

  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(Exception error) onFailure,
  }) {
    final self = this;
    if (self is Success<T>) return onSuccess(self.data);
    if (self is FailureResult<T>) return onFailure(self.error);
    throw StateError('Unhandled Result type');
  }
}

class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);
}

class FailureResult<T> extends Result<T> {
  final Exception error;
  const FailureResult(this.error);
}
