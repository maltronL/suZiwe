sealed class Result<T> {
  const Result();

  const factory Result.success(T data) = Success;
  const factory Result.failure(String message) = Failure;

  bool get isSuccess => switch(this) {
    Success() => true,
    Failure() => false,
  };

  bool get isFailure => !isSuccess;

  T? get data => switch(this) {
    Success(data: final d) => d,
    Failure() => null,
  };

  String? get error => switch(this) {
    Success() => null,
    Failure(message: final m) => m,
  };

  R when<R>({
    required R Function(T data) success,
    required R Function(String message) failure,
  }) => switch(this) {
    Success(data: final d) => success(d),
    Failure(message: final m) => failure(m),
  };

  R maybeWhen<R>({
    R Function(T data)? success,
    R Function(String message)? failure,
    required R Function() orElse,
  }) => switch(this) {
    Success(data: final d) => success?.call(d) ?? orElse(),
    Failure(message: final m) => failure?.call(m) ?? orElse(),
  };

  R map<R>({
    required R Function(Success<T>) success,
    required R Function(Failure<T>) failure,
  }) => switch(this) {
    Success() => success(this as Success<T>),
    Failure() => failure(this as Failure<T>),
  };

  R? mapOrNull<R>({
    R Function(Success<T>)? success,
    R Function(Failure<T>)? failure,
  }) => switch(this) {
    Success() => success?.call(this as Success<T>),
    Failure() => failure?.call(this as Failure<T>),
  };
}

class Success<T> extends Result<T> {
  @override
  final T data;
  const Success(this.data);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Success<T> &&
              runtimeType == other.runtimeType &&
              data == other.data;

  @override
  int get hashCode => data.hashCode;

  @override
  String toString() => 'Success(data: $data)';
}

class Failure<T> extends Result<T> {
  final String message;
  const Failure(this.message);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is Failure<T> &&
              runtimeType == other.runtimeType &&
              message == other.message;

  @override
  int get hashCode => message.hashCode;

  @override
  String toString() => 'Failure(message: $message)';
}

extension ToResultExtension<T> on T {
  Result<T> toSuccess() => Success(this);
}