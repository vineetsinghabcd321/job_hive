import 'package:dio/dio.dart';

import 'api_error_handler.dart';

class ApiClient {
  ApiClient(this._dio);

  final Dio _dio;

  Future<Response<dynamic>> _request(
    Future<Response<dynamic>> Function() request,
  ) async {
    try {
      return await request();
    } on DioException catch (error) {
      throw ApiErrorHandler.handle(error);
    }
  }

  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) {
    return _request(() => _dio.get(path, queryParameters: queryParameters));
  }

  Future<Response<dynamic>> post(String path, {dynamic data}) {
    return _request(() => _dio.post(path, data: data));
  }

  Future<Response<dynamic>> put(String path, {dynamic data}) {
    return _request(() => _dio.put(path, data: data));
  }

  Future<Response<dynamic>> patch(String path, {dynamic data}) {
    return _request(() => _dio.patch(path, data: data));
  }

  Future<Response<dynamic>> delete(String path, {dynamic data}) {
    return _request(() => _dio.delete(path, data: data));
  }
}