import 'package:meta/meta.dart';

@immutable
sealed class Result<T> {
  const Result();

  R match<R>({
    required R Function(T value) onSuccess,
    required R Function(ResultError error) onError,
  }) => switch (this) {
    Success(:final value) => onSuccess(value),
    Failure(:final error) => onError(error),
  };

  void when({
    required void Function(T value) ok,
    required void Function(ResultError error) err,
  }) => match(onSuccess: ok, onError: err);

  bool get isSuccessful => this is Success<T>;
  bool get isError => this is Failure<T>;

  Result<T> onSuccess(void Function(T value) callback) {
    if (this case Success(:final value)) callback(value);
    return this;
  }

  Result<T> onError(void Function(ResultError error) callback) {
    if (this case Failure(:final error)) callback(error);
    return this;
  }

  Result<U> map<U>(U Function(T value) transform) => switch (this) {
    Success(:final value) => Success(transform(value)),
    Failure(:final error) => Failure<U>(error),
  };

  Result<T> mapError(ResultError Function(ResultError error) transform) =>
      switch (this) {
        Success() => this,
        Failure(:final error) => Failure(transform(error)),
      };

  Result<U> flatMap<U>(Result<U> Function(T value) transform) => switch (this) {
    Success(:final value) => transform(value),
    Failure(:final error) => Failure<U>(error),
  };

  T getOrElse(T Function(ResultError error) orElse) => switch (this) {
    Success(:final value) => value,
    Failure(:final error) => orElse(error),
  };

  T? get valueOrNull => switch (this) {
    Success(:final value) => value,
    Failure() => null,
  };

  ResultError? get errorOrNull => switch (this) {
    Success() => null,
    Failure(:final error) => error,
  };
}

@immutable
class ResultError {
  const ResultError(this.message);
  final String message;

  @override
  bool operator ==(Object other) =>
      other is ResultError && other.message == message;

  @override
  int get hashCode => message.hashCode;

  @override
  String toString() => message;
}

@immutable
final class Success<T> extends Result<T> {
  const Success(this.value);
  final T value;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Success<T> && other.value == value);

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'Success($value)';
}

@immutable
final class Failure<T> extends Result<T> {
  const Failure(this.error);
  final ResultError error;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is Failure<T> && other.error == error);

  @override
  int get hashCode => error.hashCode;

  @override
  String toString() => 'Failure($error)';
}

Result<T> ok<T>(T value) => Success(value);
Result<T> err<T>(ResultError error) => Failure(error);
