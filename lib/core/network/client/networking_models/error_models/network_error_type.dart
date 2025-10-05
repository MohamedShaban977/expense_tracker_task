/// contains any network error associated with its [statusCode]
enum NetworkErrorType {
  badRequest(400),
  unauthorized(401),
  forbidden(403),
  notFound(404),
  conflict(409),
  internalServerError(500),
  badResponse(512),
  noInternetConnection(900),
  responseExposed(901);

  /// Http Status code
  final int statusCode;
  const NetworkErrorType(this.statusCode);

  /// Maps status code to [NetworkErrorType]
  ///
  /// there's special status codes used to map to special error types (non-http) errors
  /// 900 => [noInternetConnection]
  /// 901 => [responseExposed]
  static NetworkErrorType getType(int code) => values.firstWhere(
        (element) => element.statusCode == code,
        orElse: () => noInternetConnection,
      );
}
