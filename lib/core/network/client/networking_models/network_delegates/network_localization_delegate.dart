/// This class is used to get the locale of the device to be used in the request
/// to the server to get the correct language of the response.
abstract interface class NetworkLocalizationDelegate {
  /// Returns the locale of the device as String (e.g. `ar`).
  Future<String> getLocale();
}
