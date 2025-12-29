import 'package:dio/dio.dart';

class BadNetworkException extends DioException implements Exception {
  BadNetworkException({required super.requestOptions});
}

class InternalServerException extends DioException implements Exception {
  InternalServerException({required super.requestOptions});
}

class UnauthenticatedException extends DioException implements Exception {
  UnauthenticatedException({required super.requestOptions});
}

class UnauthorizedException extends DioException implements Exception {
  UnauthorizedException({required super.requestOptions, super.response, super.error, super.type, this.errorMessage});

  final String? errorMessage;
}

class ApiException extends DioException implements Exception {
  ApiException({required this.errorMessage, required super.requestOptions, super.response, super.error, super.type});

  final String errorMessage;
}

class InvalidJsonFormatException extends DioException implements Exception {
  InvalidJsonFormatException({required super.requestOptions});
}

class TimeoutException extends DioException implements Exception {
  TimeoutException({required super.requestOptions});
}

class RevokeTokenException extends DioException implements Exception {
  RevokeTokenException({required super.requestOptions});
}

class SomethingWentWrongException extends DioException implements Exception {
  SomethingWentWrongException({
    required super.requestOptions,
    super.response,
    super.error,
    super.type,
    this.errorMessage,
  });

  final String? errorMessage;
}
