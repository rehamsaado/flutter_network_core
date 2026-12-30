import 'package:equatable/equatable.dart';

/// Base class for all failures in the application.
abstract class Failure extends Equatable {
  final String message;
  final int? statusCode;

  const Failure({required this.message, this.statusCode});

  @override
  List<Object?> get props => [message, statusCode];
}

/// Represents a failure that occurred on the server.
class ServerFailure extends Failure {
  const ServerFailure({super.message = 'Server Error', super.statusCode});
}

/// Represents a failure due to lack of authorization (401).
class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({
    super.message = 'Unauthorized access',
    super.statusCode = 401,
  });
}

/// Represents a failure during local cache operations.
class CacheFailure extends Failure {
  const CacheFailure({super.message = 'Cache Error'});
}

/// Represents a failure due to network connectivity issues.
class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'No Internet Connection'});
}

/// Represents a failure due to a timeout.
class TimeoutFailure extends Failure {
  const TimeoutFailure({super.message = 'Connection Timeout'});
}

/// Represents a failure when a resource is not found (404).
class NotFoundFailure extends Failure {
  const NotFoundFailure({
    super.message = 'Resource not found',
    super.statusCode = 404,
  });
}
