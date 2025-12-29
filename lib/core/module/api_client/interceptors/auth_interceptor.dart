import 'package:boby_ai_movie_app/core/constants/app_constants.dart';
import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['Authorization'] = 'Bearer ${AppConstants.apiKey}';
    handler.next(options);
  }
}
