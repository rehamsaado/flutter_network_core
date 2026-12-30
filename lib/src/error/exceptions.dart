import 'package:equatable/equatable.dart';

/// Base class for all exceptions in the application.
abstract class AppException extends Equatable implements Exception {
  final String message;
  final int? statusCode;

  const AppException(this.message, [this.statusCode]);

  @override
  List<Object?> get props => [message, statusCode];

  @override
  String toString() =>
      '$runtimeType: $message${statusCode != null ? ' (Status: $statusCode)' : ''}';
}

/// Thrown when the server returns an error.
class ServerException extends AppException {
  const ServerException([super.message = 'Server Error', super.statusCode]);
}

/// Thrown when there is no internet connection.
class NetworkException extends AppException {
  const NetworkException([super.message = 'No Internet Connection']);
}

/// Thrown when a request is unauthorized (401).
class UnauthorizedException extends AppException {
  const UnauthorizedException([
    super.message = 'Unauthorized access',
    super.statusCode = 401,
  ]);
}

/// Thrown when a resource is not found (404).
class NotFoundException extends AppException {
  const NotFoundException([
    super.message = 'Resource not found',
    super.statusCode = 404,
  ]);
}

/// Thrown when a request times out.
class TimeoutException extends AppException {
  const TimeoutException([super.message = 'Connection Timeout']);
}

/// Thrown during cache operations.
class CacheException extends AppException {
  const CacheException([super.message = 'Cache Error']);
}
