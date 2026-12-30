import 'package:dio/dio.dart';

/// Interceptor that injects auth tokens, sets default headers, and logs optionally.
class AuthInterceptor extends Interceptor {
  final Future<String?> Function()? tokenProvider;
  final void Function(String message)? logger;
  final Future<String?> Function()? onUnauthorized;

  AuthInterceptor({this.tokenProvider, this.logger, this.onUnauthorized});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.headers['Content-Type'] = 'application/json';
    options.headers['Accept'] = 'application/json';

    if (tokenProvider != null) {
      try {
        final token = await tokenProvider!();
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
      } catch (_) {
        // Silently ignore token provider errors
      }
    }

    if (logger != null) {
      logger!('🚀 [REQUEST] ${options.method} => PATH: ${options.path}');
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (logger != null) {
      logger!(
        '✅ [RESPONSE] ${response.statusCode} => PATH: ${response.requestOptions.path}',
      );
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (logger != null) {
      logger!(
        '❌ [ERROR] ${err.response?.statusCode} => MESSAGE: ${err.message}',
      );
    }

    if (err.response?.statusCode == 401 && onUnauthorized != null) {
      try {
        await onUnauthorized!();
      } catch (_) {}
    }

    super.onError(err, handler);
  }
}
