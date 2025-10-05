part of 'authentication_bloc.dart';

class AuthenticationState extends Equatable {
  const AuthenticationState({
    this.status = AuthenticationStatus.unauthenticated,
    this.invalidateCache = false,
    this.didLogout = false,
    this.isUnauthorized = false,
  });

  final AuthenticationStatus status;

  /// This flag determines if the cache should be refreshed, it's used
  /// to show to the correct home data based on user authentication status
  /// it should be true when the user logs out or logs in, otherwise it should
  /// stay false
  final bool invalidateCache;

  final bool didLogout;

  /// This flag determines if the user is unauthorized, it's used when user
  /// token expires
  final bool isUnauthorized;

  bool get isAuthed => status == AuthenticationStatus.authenticated;

  bool get isLoading => status == AuthenticationStatus.loading;

  AuthenticationState copyWith({
    AuthenticationStatus? status,
    bool? invalidateCache,
    bool? didLogout,
    bool? isUnauthorized,
  }) =>
      AuthenticationState(
        status: status ?? this.status,
        invalidateCache: invalidateCache ?? this.invalidateCache,
        didLogout: didLogout ?? this.didLogout,
        isUnauthorized: isUnauthorized ?? false,
      );

  @override
  List<Object> get props => [
        status,
        invalidateCache,
        isUnauthorized,
      ];
}
