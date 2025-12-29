import 'package:boby_ai_movie_app/core/logger/log_it.dart';
import 'package:boby_ai_movie_app/core/module/api_client/exceptions/network_exceptions.dart';
import 'package:dio/dio.dart';

class SomethingWentWrongInterceptor extends Interceptor {
  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.type == DioExceptionType.cancel) {
      logger.info('İstek iptal edildi: ${err.requestOptions.path}');
      return handler.next(err);
    }

    logger.error('SomethingWentWrongInterceptor\n${err.response}');

    // API'den dönen hata mesajını parse et
    String? errorMessage;
    try {
      final responseData = err.response?.data;
      if (responseData is Map<String, dynamic>) {
        final response = responseData['response'] as Map<String, dynamic>?;
        errorMessage = response?['message'] as String?;
      }
    } catch (_) {
      // Parse hatası olursa varsayılan mesajı kullan
    }

    handler.reject(
      SomethingWentWrongException(
        requestOptions: err.requestOptions,
        response: err.response,
        error: err.error,
        type: err.type,
        errorMessage: errorMessage,
      ),
    );
  }
}
