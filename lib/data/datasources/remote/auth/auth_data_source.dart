abstract interface class AuthDataSource {
  Future<bool?> login({required String email, required String password});

  /// Logs out the user.
  Future<bool?> logout();

  /// Checks if the user is authenticated.
  Future<bool?> checkAuthState();
}
