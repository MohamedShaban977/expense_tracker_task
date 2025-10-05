import 'package:expense_tracker_lite/core/network/client/index.dart';

/// Wraps the response data, status code, message, and sign key
///
base class BaseResponse<T> {
  BaseResponse({
    this.status,
    NetworkErrorType? httpStatusCode,
    this.message,
    this.data,
    this.signKey,
  }) {
    _httpStatusCode = httpStatusCode;
  }

  /// Response code by remote server
  final bool? status;

  late final NetworkErrorType? _httpStatusCode;

  /// Response message for error if any
  final String? message;

  final String? signKey;

  /// Returns either the server-side response code [_code] or
  /// the httpStatusCode [_httpStatusCode]
  int? get code => _httpStatusCode?.statusCode ?? 5;

  /// Response data if success
  final T? data;

  // Returns `true` if the error happened is HttpError
  bool get _hasHttpError =>
      _httpStatusCode != null &&
      !(_httpStatusCode.statusCode >= 200 && _httpStatusCode.statusCode <= 300);

  // Returns `true` if the error happened caused by the server
  bool get _hasServerSideError => status != true;

  /// Returns `true` if response has an error and `false` otherwise.
  bool get hasError {
    return _hasServerSideError || _hasHttpError;
  }
}

extension ToEntityMapper on BaseResponse {
  BaseResponse<K> copyWith<K>(K data) {
    return BaseResponse(
      status: status,
      httpStatusCode: _httpStatusCode,
      message: message,
      data: data,
      signKey: signKey,
    );
  }
}
