import 'package:expense_tracker_lite/core/network/client/index.dart';

/// Wraps the global networking configuration properties
final class GlobalNetworkConfig {
  /// The global base url
  String baseUrl;

  /// Enables SSL pinning when value is `true` [certificatePath] must also have a value
  final bool enableSSLPinning;

  /// Enables signing requests with uuid
  final bool enableSigningKey;

  /// TODO: Enables caching responses
  final bool enableCachingInterceptor;

  /// Handler for [NetworkAuthDelegate] events like [auth.refreshToken()] etc.
  final NetworkAuthDelegate? auth;

  /// Handler for user info.
  final NetworkUserInfoDelegate? userInfo;

  /// Handler for app info.
  final NetworkAppInfoDelegate? appInfo;

  /// Handler for localization
  final NetworkLocalizationDelegate? locale;

  /// Handler for country id provider
  final NetworkCountryDelegate? networkCountryDelegate;

  /// The path of the SSL certificate used in SSL Pinning
  ///
  /// ignored if [enableSSLPinning] value is `false`
  final String? certificatePath;

  /// The public key used in the RSA encryption algorithms.
  final String publicKey;

  /// Add `Accept-Language` header when its value is true
  final bool isLanguageRequired;

  final String hmacKey;

  Map<String, dynamic> globalHeaders;

  GlobalNetworkConfig({
    this.baseUrl = '',
    this.enableSSLPinning = false,
    this.enableSigningKey = true,
    this.enableCachingInterceptor = false,
    this.publicKey = '',
    this.locale,
    this.certificatePath,
    this.isLanguageRequired = true,
    this.auth,
    this.userInfo,
    this.appInfo,
    this.networkCountryDelegate,
    this.hmacKey = '',
    this.globalHeaders = const {},
  });
}
