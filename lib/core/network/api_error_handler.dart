import 'package:dio/dio.dart';

/// User-facing exception thrown for network or HTTP errors.
class NetworkException implements Exception {
  const NetworkException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}

/// Centralized API & network error handler.
abstract final class ApiErrorHandler {
  static NetworkException handle(DioException err) {
    final statusCode = err.response?.statusCode;
    final message = switch (err.type) {
      DioExceptionType.connectionTimeout =>
        'Connection timed out. Please check your internet and try again.',
      DioExceptionType.sendTimeout =>
        'Request took too long to send. Please try again.',
      DioExceptionType.receiveTimeout =>
        'Server took too long to respond. Please try again.',
      DioExceptionType.transformTimeout =>
        'Response processing timed out. Please try again.',
      DioExceptionType.connectionError => 'Unable to send right now. Please try again or reach out directly via email.',
      DioExceptionType.badCertificate =>
        'Secure connection failed. Please try again later.',
      DioExceptionType.cancel => 'Request was cancelled.',
      DioExceptionType.badResponse => _messageForStatus(statusCode),
      DioExceptionType.unknown => 'Failed to send inquiry. Please try again.',
    };
    return NetworkException(message, statusCode: statusCode);
  }

  /// Extracts a clean user-facing message from any thrown error.
  static String getMessage(Object error) {
    if (error is NetworkException) return error.message;
    if (error is DioException) {
      final inner = error.error;
      return inner is NetworkException ? inner.message : handle(error).message;
    }
    return 'Something went wrong. Please try again.';
  }

  static String _messageForStatus(int? code) => switch (code) {
    400 => 'Invalid request. Please check your details and try again.',
    401 => 'Unauthorized request. Please try again later.',
    403 => 'Access denied. Please try again later.',
    404 => 'Service endpoint not found (404). Please try again later.',
    408 => 'Request timed out. Please try again.',
    429 => 'Too many requests. Please wait a moment and try again.',
    500 => 'Server error (500). Please try again later.',
    502 => 'Bad gateway (502). Server is temporarily unavailable.',
    503 => 'Service unavailable (503). Please try again later.',
    _ =>
      'Unable to deliver message (HTTP ${code ?? 'error'}). Please try again.',
  };
}
