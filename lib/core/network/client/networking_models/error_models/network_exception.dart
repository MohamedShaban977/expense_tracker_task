sealed class NetworkException implements Exception {
  const NetworkException({
    this.message,
    this.errorCode,
  });

  final String? message;
  final String? errorCode;

  @override
  String toString() => message ?? 'Unknown error';
}

final class ServerException extends NetworkException {
  ServerException({
    super.message,
    super.errorCode,
    this.statusCode,
  });

  factory ServerException.fromJson(
    Map<String, dynamic> json,
    int statusCode,
  ) {
    String? message;
    if (json['errors'] != null && json['errors'] is Map<String, dynamic>) {
      if (json['errors']['email'] != null) {
        message = json['errors']['email'][0];
      } else if (json['errors']['name'] != null) {
        message = json['errors']['name'][0];
      }
    } else if (json['message'] != null) {
      message = json['message'];
    } else {
      message = 'Unknown server error';
    }
    return ServerException(
      message: message,
      statusCode: statusCode,
      errorCode: json['code']?.toString(),
    );
  }

  /// The status code of the response that caused the error (if available).
  final int? statusCode;
}

final class UnexpectedException extends NetworkException {}

final class NoInternetException extends NetworkException {}
