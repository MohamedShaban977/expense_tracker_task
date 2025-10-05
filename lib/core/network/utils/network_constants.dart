/// Contains network specific keys
///
class NetworkConstants {
  static int timeout = 60;
  static String messageKey = 'message';
  static String signKey = 'signkey';
  static String signData = 'signdata';
  static String status = 'status';
  static const noInternetConnection = 'NO_INTERNET_CONNECTION';
}

/// Contains header specific keys
///
class HeaderConst {
  static String isLanguageRequired = 'isLanguageRequired';
  static String isTokenRequired = 'isTokenRequired';
  static String isCountryCodeRequired = 'isCountryCodeRequired';
  static String isSignatureRequired = 'isSignatureCodeRequired';
  static String authHeader = 'Authorization';
  static String countryId = 'Country-Id';
  static String signKey = 'SignKey';
  static String signatureKey = 'signature';
  static String languageHeader = 'Accept-Language';
  static String forceRefresh = 'force-refresh';
}
