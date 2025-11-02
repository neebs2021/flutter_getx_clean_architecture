/// Base exception class
abstract class AppException implements Exception {
  final String message;
  final StackTrace? stackTrace;

  AppException({required this.message, this.stackTrace});

  @override
  String toString() => message;
}

/// Server-related exceptions
class ServerException extends AppException {
  final int? statusCode;

  ServerException({required super.message, this.statusCode, super.stackTrace});
}

/// Cache-related exceptions
class CacheException extends AppException {
  CacheException({required super.message, super.stackTrace});
}

/// Network-related exceptions
class NetworkException extends AppException {
  NetworkException({required super.message, super.stackTrace});
}

/// Not found exceptions
class NotFoundException extends AppException {
  NotFoundException({required super.message, super.stackTrace});
}

/// Validation exceptions
class ValidationException extends AppException {
  ValidationException({required super.message, super.stackTrace});
}
