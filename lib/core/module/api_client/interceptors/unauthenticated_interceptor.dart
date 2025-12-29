import 'package:boby_ai_movie_app/core/logger/log_it.dart';
import 'package:boby_ai_movie_app/core/module/api_client/exceptions/network_exceptions.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class UnauthenticatedInterceptor extends Interceptor {
  UnauthenticatedInterceptor();

  // Logout işleminin bir kere yapılmasını sağlamak için flag
  static bool _isLoggingOut = false;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    if (kDebugMode) {
      final startTime = DateTime.now();
      handler.next(options);
      final duration = DateTime.now().difference(startTime).inMilliseconds;
      if (duration > 1) {
        logger.info('⏱️ [INTERCEPTOR] Unauthenticated.onRequest: ${duration}ms for ${options.path}');
      }
    } else {
      handler.next(options);
    }
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final startTime = DateTime.now();

    if (err.response?.statusCode == 401) {
      logger.error('UnauthenticatedInterceptor - 401 Unauthorized');

      // Eğer logout işlemi zaten yapılıyorsa, tekrar yapma
      if (!_isLoggingOut) {
        _isLoggingOut = true;

        logger.info('UserModel token revoked due to 401 error');

        // 3 saniye sonra flag'i reset et
        Future.delayed(const Duration(seconds: 3), () {
          _isLoggingOut = false;
        });
      }

      if (kDebugMode) {
        final duration = DateTime.now().difference(startTime).inMilliseconds;
        logger.info('⏱️ [INTERCEPTOR] Unauthenticated.onError: ${duration}ms for ${err.requestOptions.path}');
      }

      return handler.reject(UnauthenticatedException(requestOptions: err.requestOptions));
    }

    handler.next(err);
  }
}
