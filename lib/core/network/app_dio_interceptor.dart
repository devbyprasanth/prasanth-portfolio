import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// User-facing exception produced by [AppDioInterceptor] on HTTP/network errors.
class NetworkException implements Exception {
  const NetworkException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Central Dio interceptor that enforces JSON headers, logs requests/responses
/// in debug builds, and normalizes Dio errors into friendly messages.
class AppDioInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers.putIfAbsent('Content-Type', () => 'application/json');
    options.headers.putIfAbsent('Accept', () => 'application/json');

    if (kDebugMode) {
      debugPrint('[DIO][REQ] ${options.method} ${options.uri}');
    }
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (kDebugMode) {
      debugPrint(
        '[DIO][RES] ${response.statusCode} ${response.requestOptions.uri}',
      );
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint(
        '[DIO][ERR] ${err.type} ${err.response?.statusCode} ${err.message}',
      );
    }
    handler.next(
      DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
        error: NetworkException(_resolveMessage(err)),
      ),
    );
  }

  String _resolveMessage(DioException err) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return 'Request timed out. Please try again in a moment.';
      case DioExceptionType.connectionError:
        return 'Unable to send right now. Please try again or reach out directly via email.';
      case DioExceptionType.badResponse:
        final code = err.response?.statusCode;
        return 'Unable to deliver message (HTTP ${code ?? 'error'}). Please try again.';
      case DioExceptionType.cancel:
        return 'Request was cancelled.';
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return 'Failed to send inquiry. Please try again.';
    }
  }
}
