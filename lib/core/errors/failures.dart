/// Base failure class for domain layer
abstract class Failure {
  final String message;

  Failure({required this.message});

  Exception toException() => Exception(message);
}

/// Server failure
class ServerFailure extends Failure {
  final int? statusCode;

  ServerFailure({required super.message, this.statusCode});
}

/// Network failure
class NetworkFailure extends Failure {
  NetworkFailure({required super.message});
}

/// Cache failure
class CacheFailure extends Failure {
  CacheFailure({required super.message});
}

/// Not found failure
class NotFoundFailure extends Failure {
  NotFoundFailure({required super.message});
}

/// Validation failure
class ValidationFailure extends Failure {
  ValidationFailure({required super.message});
}

/// Unknown failure
class UnknownFailure extends Failure {
  UnknownFailure({required super.message});
}
