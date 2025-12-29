import 'dart:async';

import 'package:boby_ai_movie_app/core/logger/log_it.dart';
import 'package:boby_ai_movie_app/core/module/api_client/exceptions/network_exceptions.dart' as nhm;
import 'package:dio/dio.dart';

class TimeoutInterceptor extends Interceptor {
  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      logger.error('TimeoutInterceptor\n${err.response}');

      return handler.reject(nhm.TimeoutException(requestOptions: err.requestOptions));
    }

    return handler.next(err);
  }
}
