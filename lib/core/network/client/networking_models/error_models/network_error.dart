import 'package:dio/dio.dart';
import 'package:expense_tracker_lite/core/network/client/index.dart';

/// Gets thrown on http network errors
final class NetworkError extends DioException {
  /// Type of the error is decided based on response status code
  final NetworkErrorType errorType;

  NetworkError({
    required super.requestOptions,
    required this.errorType,
    super.error,
    super.response,
    super.type,
  });

  /// Creates [NetworkError] instance based on the [statusCode]
  factory NetworkError.errorFromCode({
    required RequestOptions options,
    required int statusCode,
    required dynamic error,
    Response<dynamic>? response,
  }) {
    return NetworkError(
      requestOptions: options,
      error: error,
      errorType: NetworkErrorType.getType(statusCode),
      response: response,
    );
  }
}
