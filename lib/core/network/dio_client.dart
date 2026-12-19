import 'package:dio/dio.dart';

import 'app_dio_interceptor.dart';

/// Shared HTTP client configured with timeouts and [AppDioInterceptor].
class DioClient {
  DioClient({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                connectTimeout: const Duration(seconds: 15),
                sendTimeout: const Duration(seconds: 15),
                receiveTimeout: const Duration(seconds: 20),
                headers: const {
                  'Content-Type': 'application/json',
                  'Accept': 'application/json',
                },
              ),
            ) {
    _dio.interceptors.add(AppDioInterceptor());
  }

  final Dio _dio;

  Future<Response<T>> post<T>(
    String url, {
    required Map<String, dynamic> data,
  }) {
    return _dio.post<T>(url, data: data);
  }
}
