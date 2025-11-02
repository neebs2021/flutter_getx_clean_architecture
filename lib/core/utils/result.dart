import 'package:getx_clean_arch_template/core/errors/failures.dart';

/// Result type for handling success/failure states
sealed class Result<T> {
  const Result();

  R when<R>({required R Function(T data) success, required R Function(Failure failure) failure}) {
    if (this is Success<T>) {
      return success((this as Success<T>).data);
    } else {
      return failure((this as FailureResult<T>).failure);
    }
  }

  R maybeWhen<R>({
    required R Function(T data) success,
    required R Function(Failure failure) failure,
    required R Function() orElse,
  }) {
    if (this is Success<T>) {
      return success((this as Success<T>).data);
    } else if (this is FailureResult<T>) {
      return failure((this as FailureResult<T>).failure);
    } else {
      return orElse();
    }
  }
}

class Success<T> extends Result<T> {
  final T data;

  const Success(this.data);
}

/// Represents a failure result
class FailureResult<T> extends Result<T> {
  final Failure failure;

  const FailureResult(this.failure);
}

/// Alias for backwards compatibility - represents a failure result
// ignore: camel_case_types
typedef Failure_ = FailureResult;
