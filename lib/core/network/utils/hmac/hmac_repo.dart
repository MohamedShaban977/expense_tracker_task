/// This is the interface for the HMAC repository. It is used to generate the
/// HMAC signature for the request.
///
/// see also: [HmacRepoImpl]
abstract interface class HmacRepo {
  /// Generates the HMAC signature for the request.
  ///
  /// [method] is the HTTP method of the request.
  /// [url] is the URL of the request.
  /// [parameters] is the parameters of the request.
  String generateSignature({
    required String method,
    required String url,
    required Map<String, dynamic> parameters,
    required String hmacKey,
  });

  /// Generates the HMAC input for the request.
  /// [method] is the HTTP method of the request.
  /// [url] is the URL of the request.
  /// [parameters] is the parameters of the request.
  String generateHmacInput({
    required String method,
    required String url,
    required Map<String, dynamic> parameters,
  });

  /// Generates the HMAC secret for the request.
  /// [input] is the HMAC input.
  /// [key] is the HMAC key.
  String generateHmacSecret({
    required String input,
    required String key,
  });
}
