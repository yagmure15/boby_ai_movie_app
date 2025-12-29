import 'package:boby_ai_movie_app/core/logger/log_it.dart';
import 'package:boby_ai_movie_app/core/module/api_client/exceptions/network_exceptions.dart';
import 'package:dio/dio.dart';

class InternalServerErrorInterceptor extends Interceptor {
  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response != null) {
      if (err.response!.statusCode != null && err.response!.statusCode! >= 500 && err.response!.statusCode! < 600) {
        logger.error('InternalServerErrorInterceptor\n${err.response}');
        return handler.reject(InternalServerException(requestOptions: err.requestOptions));
      }
    }
    return handler.next(err);
  }
}
