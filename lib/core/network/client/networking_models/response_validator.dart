
/// Blueprint used to validate response signature using the [publicKey] and compares it to a given [signature]
abstract class ResponseValidator {
  /// Public key that is used to hash the text
  final String publicKey;

  ResponseValidator(this.publicKey);

  /// Verifies Plain text against the hashed signature supplied as params
  ///
  /// [plainText]  the plain text message that's going to be verified
  /// e.g.: it's the response
  /// [signature] the signature received that needs to be validated against [plainText]
  /// e.g.: it's the hash signature received from server along with the response
  ///
  /// Returns true in case the hashed-[plainText] is equals to the [signature]
  /// otherwise returns false
  bool verifySignature({required String plainText, required String signature});
}
