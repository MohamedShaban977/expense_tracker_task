/// Delegate to handle authentication for the network layer client.
abstract interface class NetworkAuthDelegate {
  /// Returns the authentication token as String.
  Future<String> getToken();

  /// Refresh the authentication token and returns String otherwise if failed to
  /// refresh returns null.
  Future<String?> refreshToken();

  /// Invoked when the refreshToken failed to refresh the token and throws
  /// 401 unauthorized error.
  Future<void> onRefreshFail();

  /// Invoked when response validation fails
  ///
  /// i.e.: Called upon unauthorized or invalid signature
  dynamic onInvalidResponse();
}
