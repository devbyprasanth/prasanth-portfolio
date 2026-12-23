import 'package:dio/dio.dart';

import '../constants/api_endpoints.dart';
import 'api_error_handler.dart';

/// Call anywhere with `ApiService.get(url)`, `ApiService.post(url, payload: ...)`, etc.
class ApiService {
  ApiService._();

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      headers: const {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  )..interceptors.add(_interceptor());

  static InterceptorsWrapper _interceptor() => InterceptorsWrapper(
    onRequest: (options, handler) {
      options.headers.putIfAbsent('Content-Type', () => 'application/json');
      options.headers.putIfAbsent('Accept', () => 'application/json');
      handler.next(options);
    },
    onResponse: (res, handler) {
      handler.next(res);
    },
    onError: (err, handler) {
      handler.next(
        DioException(
          requestOptions: err.requestOptions,
          response: err.response,
          type: err.type,
          error: ApiErrorHandler.handle(err),
        ),
      );
    },
  );

  static Future<Response> get(String url) => _dio.get(url);

  static Future<Response> post(String url, {dynamic payload}) =>
      _dio.post(url, data: payload);

  static Future<Response> put(String url, {dynamic payload}) =>
      _dio.put(url, data: payload);

  static Future<Response> delete(String url, {dynamic payload}) =>
      _dio.delete(url, data: payload);
}
