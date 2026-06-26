import 'package:rick_and_morty_clean/core/errors/failures.dart';

sealed class Result<T> {
  const Result();

  bool get isSuccess => this is Success<T>;

  bool get isFailure => this is ResultFailure<T>;

  R fold<R>(
    R Function(Failure failure) onFailure,
    R Function(T data) onSuccess,
  ) {
    final self = this;
    return switch (self) {
      Success<T>() => onSuccess(self.data),
      ResultFailure<T>() => onFailure(self.failure),
    };
  }

  T? get dataOrNull {
    final self = this;
    return self is Success<T> ? self.data : null;
  }

  Failure? get failureOrNull {
    final self = this;
    return self is ResultFailure<T> ? self.failure : null;
  }
}

final class Success<T> extends Result<T> {
  const Success(this.data);

  final T data;
}

final class ResultFailure<T> extends Result<T> {
  const ResultFailure(this.failure);

  final Failure failure;
}
