import 'package:dio/dio.dart';

import 'api_exception.dart';

class ApiErrorHandler {
  const ApiErrorHandler._();

  static ApiException handle(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiException(
          message: 'Connection timeout. Please try again.',
          debugMessage: error.message,
        );
      case DioExceptionType.sendTimeout:
        return ApiException(
          message: 'Request timeout. Please try again.',
          debugMessage: error.message,
        );
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return ApiException(
          message: 'Server response timeout.',
          debugMessage: error.message,
        );
      case DioExceptionType.connectionError:
        return ApiException(
          message: 'No Internet Connection',
          debugMessage: error.message,
        );
      case DioExceptionType.badResponse:
        return _handleResponse(error.response);
      case DioExceptionType.cancel:
        return ApiException(
          message: 'The request was cancelled.',
          debugMessage: error.message,
        );
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return ApiException(
          message: 'Something went wrong.',
          debugMessage: error.message,
        );
    }
  }

  static ApiException _handleResponse(Response<dynamic>? response) {
    final statusCode = response?.statusCode;
    final debugMessage = response?.data?.toString();

    final message = switch (statusCode) {
      400 => 'Invalid request',
      401 => 'Unauthorized access',
      403 => 'Access denied',
      404 => 'Data not found',
      500 || 502 || 503 => 'Server is unavailable. Please try again later.',
      _ => 'Something went wrong.',
    };

    return ApiException(
      message: message,
      debugMessage: debugMessage,
      statusCode: statusCode,
    );
  }
}
