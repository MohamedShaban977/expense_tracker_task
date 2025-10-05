/// This enum is used to determine the authentication status of the user.
enum AuthenticationStatus {
  /// Represents that the user is authenticated and his profile is complete.
  authenticated,

  /// Represents that the user is not authenticated.
  ///
  /// This state is emitted when there's no logged in user stored.
  unauthenticated,

  /// Represents an intermediate state that decides whether the user
  /// in the [authenticated] state or [profileIncomplete] state.
  ///
  /// This state is emitted when the user verified his phone number.
  userDataToBeFetched,

  /// Represents a state where the authentication status is not yet determined.
  undetermined,

  /// Represents a state where the authentication status is being determined.
  loading,
}
