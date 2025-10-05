import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:expense_tracker_lite/core/enums/authentication_status.dart';
import 'package:expense_tracker_lite/domain/base/usecase.dart';
import 'package:expense_tracker_lite/domain/usecases/auth/check_auth_state_use_case.dart';
import 'package:expense_tracker_lite/domain/usecases/auth/logout_use_case.dart';
import 'package:injectable/injectable.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

/// Responsible for handling user authentication state
///
/// It could be one of the following states:
/// - [AuthenticationStatus.undetermined] => Initial state.
/// - [AuthenticationStatus.unauthenticated] => User not logged in (i.e. Visitor).
/// - [AuthenticationStatus.userDataToBeFetched] => user token exists but user data is to be fetched.
/// - [AuthenticationStatus.authenticated] => User is authenticated and logged in.

@lazySingleton
class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  AuthenticationBloc({
    required this.checkAuthStateUseCase,
    required this.logoutUseCase,
  }) : super(
         const AuthenticationState(status: AuthenticationStatus.undetermined),
       ) {
    on<AuthenticatedStatusUpdated>(_onAuthenticatedStatusUpdated);
    on<UserDataToBeFetchedStatusUpdated>(_onUserToBeFetchedStatusUpdated);
    on<AuthenticationLogoutRequested>(_onAuthenticationLogoutRequested);
    on<AuthenticationStatusChecked>(_onAuthStatusChecked);
  }

  final CheckAuthStateUseCase checkAuthStateUseCase;
  final LogoutUseCase logoutUseCase;

  void _onAuthenticatedStatusUpdated(
    AuthenticatedStatusUpdated event,
    Emitter<AuthenticationState> emit,
  ) => emit(state.copyWith(status: AuthenticationStatus.authenticated));

  Future<void> _onUserToBeFetchedStatusUpdated(
    UserDataToBeFetchedStatusUpdated event,
    Emitter<AuthenticationState> emit,
  ) async => emit(
    state.copyWith(
      status: AuthenticationStatus.userDataToBeFetched,
      invalidateCache: event.invalidateCache,
    ),
  );

  Future<void> _onAuthStatusChecked(
    AuthenticationStatusChecked event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(state.copyWith(status: AuthenticationStatus.undetermined));
    final either = await checkAuthStateUseCase(const NoParams());
    either.fold(
      (failure) =>
          emit(state.copyWith(status: AuthenticationStatus.unauthenticated)),
      (authStatus) {
        if (authStatus == null) {
          emit(state.copyWith(status: AuthenticationStatus.unauthenticated));
        } else {
          emit(
            state.copyWith(status: AuthenticationStatus.userDataToBeFetched),
          );
        }
      },
    );
  }

  Future<void> _onAuthenticationLogoutRequested(
    AuthenticationLogoutRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(state.copyWith(status: AuthenticationStatus.loading));
    await logoutUseCase(const NoParams());
    emit(
      state.copyWith(
        status: AuthenticationStatus.unauthenticated,
        invalidateCache: true,
        didLogout: true,
        isUnauthorized: event.isUnauthorized,
      ),
    );
  }
}
