import 'package:boby_ai_movie_app/core/logger/log_it.dart';
import 'package:boby_ai_movie_app/core/module/api_client/exceptions/network_exceptions.dart';
import 'package:dio/dio.dart';

class ApiErrorInterceptor extends Interceptor {
  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response != null &&
        err.response!.statusCode != null &&
        (err.response!.statusCode! == 400 || err.response!.statusCode == 404)) {
      logger.error('ApiErrorInterceptor\n${err.response}');

      try {
        // Response data'sını direkt Map olarak al
        final responseData = err.response?.data as Map<String, dynamic>?;

        if (responseData != null) {
          var errorMessage = 'Bir hata oluştu';

          // Önce 'message' key'ini kontrol et
          if (responseData.containsKey('message')) {
            final messageValue = responseData['message'];

            if (messageValue is String) {
              // Eğer message direkt string ise kullan
              errorMessage = messageValue;
            } else if (messageValue is Map) {
              // Eğer message Map ise, ilk value'yu al
              final firstValue = messageValue.values.first;
              if (firstValue is List && firstValue.isNotEmpty) {
                errorMessage = firstValue.first.toString();
              } else {
                errorMessage = firstValue.toString();
              }
            }
          }
          // 'title' key'ini kontrol et
          else if (responseData.containsKey('title')) {
            final title = responseData['title'] as String;

            if (title == 'One or more validation errors occurred.') {
              return handler.reject(InvalidJsonFormatException(requestOptions: err.requestOptions));
            } else {
              errorMessage = title;
            }
          }
          // 'error' key'ini kontrol et
          else if (responseData.containsKey('error')) {
            errorMessage = responseData['error'].toString();
          }

          return handler.reject(
            ApiException(
              errorMessage: errorMessage,
              requestOptions: err.requestOptions,
              response: err.response,
              error: err.error,
              type: err.type,
            ),
          );
        }
      } catch (e) {
        logger.error('ApiErrorInterceptor parse error: $e');
        return handler.reject(InternalServerException(requestOptions: err.requestOptions));
      }
    }

    return handler.next(err);
  }
}
