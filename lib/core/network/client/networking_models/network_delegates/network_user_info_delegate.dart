/// Delegate to get user info which is usually used in [SlackInterceptor]
abstract interface class NetworkUserInfoDelegate {
  String? get userName;

  String? get userPhone;
}
