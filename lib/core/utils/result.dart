import '../errors/failure.dart';

sealed class Result<T> {
  const Result();

  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
  });
}

final class Success<T> extends Result<T> {
  const Success(this.data);
  final T data;

  @override
  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
  }) =>
      success(data);
}

final class Fail<T> extends Result<T> {
  const Fail(this.error);
  final Failure error;

  @override
  R when<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
  }) =>
      failure(error);
}

extension ResultX<T> on Result<T> {
  T? get dataOrNull => when(success: (d) => d, failure: (_) => null);
  Failure? get failureOrNull => when(success: (_) => null, failure: (f) => f);
  bool get isSuccess => when(success: (_) => true, failure: (_) => false);
}

