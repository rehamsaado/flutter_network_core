import 'package:dio/dio.dart';

import 'exceptions.dart';
import 'failures.dart';

/// Maps a [DioException] to a domain [Failure] or [AppException].
AppException mapDioException(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return const TimeoutException();

    case DioExceptionType.connectionError:
      return const NetworkException();

    case DioExceptionType.cancel:
      return const ServerException('Request cancelled');

    case DioExceptionType.badCertificate:
      return const ServerException('Bad certificate');

    case DioExceptionType.badResponse:
      final statusCode = error.response?.statusCode;
      final serverMessage =
          _extractErrorMessage(error.response?.data) ??
          error.message ??
          'Server Error';

      switch (statusCode) {
        case 401:
          return UnauthorizedException(serverMessage, statusCode);
        case 403:
          return ServerException(serverMessage, statusCode);
        case 404:
          return NotFoundException(serverMessage, statusCode);
        case 422:
          return ServerException(serverMessage, statusCode);
        default:
          return ServerException(serverMessage, statusCode);
      }

    case DioExceptionType.unknown:
      return ServerException(
        error.message ?? 'Unknown server error',
        error.response?.statusCode,
      );
  }
}

/// Converts a mapped [AppException] into a [Failure].
Failure exceptionToFailure(AppException exception) {
  switch (exception) {
    case ServerException():
      return ServerFailure(
        message: exception.message,
        statusCode: exception.statusCode,
      );
    case NetworkException():
      return const NetworkFailure();
    case UnauthorizedException():
      return UnauthorizedFailure(
        message: exception.message,
        statusCode: exception.statusCode,
      );
    case NotFoundException():
      return NotFoundFailure(
        message: exception.message,
        statusCode: exception.statusCode,
      );
    case TimeoutException():
      return const TimeoutFailure();
    case CacheException():
      return const CacheFailure();
    case _:
      return ServerFailure(
        message: exception.message,
        statusCode: exception.statusCode,
      );
  }
}

String? _extractErrorMessage(dynamic data) {
  if (data is Map<String, dynamic>) {
    final message = data['message'];
    if (message is String && message.isNotEmpty) return message;
    final errors = data['errors'];
    if (errors is Map && errors.isNotEmpty) {
      final first = errors.values.first;
      if (first is String && first.isNotEmpty) return first;
    }
  }
  return null;
}
