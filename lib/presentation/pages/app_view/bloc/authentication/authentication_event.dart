part of 'authentication_bloc.dart';

sealed class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object> get props => [];
}

/// Event to be fired when user is logged out.
final class AuthenticationLogoutRequested extends AuthenticationEvent {
  const AuthenticationLogoutRequested({
    required this.phoneNumber,
    this.isUnauthorized = false,
  });

  /// Phone number of the user to be logged out.
  final String phoneNumber;
  final bool isUnauthorized;

  @override
  List<Object> get props => [phoneNumber, isUnauthorized];
}

final class AuthenticationStatusChecked extends AuthenticationEvent {
  const AuthenticationStatusChecked();
}

final class ProfileIncompleteStatusUpdated extends AuthenticationEvent {
  const ProfileIncompleteStatusUpdated();
}

final class UserDataToBeFetchedStatusUpdated extends AuthenticationEvent {
  final bool? invalidateCache;

  const UserDataToBeFetchedStatusUpdated({this.invalidateCache});
}

final class AuthenticatedStatusUpdated extends AuthenticationEvent {
  const AuthenticatedStatusUpdated();
}

final class BiometricAuthenticationRequired extends AuthenticationEvent {
  const BiometricAuthenticationRequired();
}
