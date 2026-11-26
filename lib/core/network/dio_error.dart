import 'package:dio/dio.dart';

class DioError implements Exception {
  const DioError({
    required this.message,
    this.statusCode,
  });

  final String message;
  final int? statusCode;

  factory DioError.fromDioException(DioException exception) {
    return DioError(
      message: _messageFor(exception),
      statusCode: exception.response?.statusCode,
    );
  }

  static String _messageFor(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return 'The request timed out. Please try again.';
      case DioExceptionType.connectionError:
        return 'No internet connection. Please check your network.';
      case DioExceptionType.badResponse:
        return 'The server returned an invalid response.';
      case DioExceptionType.cancel:
        return 'The request was cancelled.';
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return 'Something went wrong. Please try again.';
    }
  }

  @override
  String toString() => message;
}