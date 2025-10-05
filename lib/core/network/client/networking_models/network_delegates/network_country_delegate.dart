/// This class is used to get the current country that is selected by the user
/// and is used when the [RouteConfig.enableCountryHeader] is true.
abstract interface class NetworkCountryDelegate {
  /// Returns the current country id.
  Future<String> getCountryId();
}
