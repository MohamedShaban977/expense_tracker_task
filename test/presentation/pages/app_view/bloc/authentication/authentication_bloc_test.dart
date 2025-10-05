import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/enums/authentication_status.dart';
import 'package:expense_tracker_lite/core/error/app_exception.dart';
import 'package:expense_tracker_lite/domain/base/usecase.dart';
import 'package:expense_tracker_lite/domain/usecases/auth/check_auth_state_use_case.dart';
import 'package:expense_tracker_lite/domain/usecases/auth/logout_use_case.dart';
import 'package:expense_tracker_lite/presentation/pages/app_view/bloc/authentication/authentication_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockCheckAuthStateUseCase extends Mock implements CheckAuthStateUseCase {}

class MockLogoutUseCase extends Mock implements LogoutUseCase {}

void main() {
  late MockCheckAuthStateUseCase mockCheckAuthState;
  late MockLogoutUseCase mockLogout;

  setUp(() {
    mockCheckAuthState = MockCheckAuthStateUseCase();
    mockLogout = MockLogoutUseCase();
  });

  AuthenticationBloc buildBloc() => AuthenticationBloc(
    checkAuthStateUseCase: mockCheckAuthState,
    logoutUseCase: mockLogout,
  );

  group('AuthenticationStatusChecked', () {
    blocTest<AuthenticationBloc, AuthenticationState>(
      'emits [undetermined, unauthenticated] when use case returns Left',
      setUp: () {
        when(
          () => mockCheckAuthState.call(const NoParams()),
        ).thenAnswer((_) async => const Left(AppUnexpectedException()));
      },
      build: buildBloc,
      act: (bloc) => bloc.add(const AuthenticationStatusChecked()),
      expect: () => [
        const AuthenticationState(status: AuthenticationStatus.undetermined),
        const AuthenticationState(),
      ],
      verify: (_) {
        verify(() => mockCheckAuthState.call(const NoParams())).called(1);
      },
    );

    blocTest<AuthenticationBloc, AuthenticationState>(
      'emits [undetermined, unauthenticated] when authStatus is null',
      setUp: () {
        when(
          () => mockCheckAuthState.call(const NoParams()),
        ).thenAnswer((_) async => const Right(null));
      },
      build: buildBloc,
      act: (bloc) => bloc.add(const AuthenticationStatusChecked()),
      expect: () => [
        const AuthenticationState(status: AuthenticationStatus.undetermined),
        const AuthenticationState(),
      ],
    );

    blocTest<AuthenticationBloc, AuthenticationState>(
      'emits [undetermined, userDataToBeFetched] when authStatus is true',
      setUp: () {
        when(
          () => mockCheckAuthState.call(const NoParams()),
        ).thenAnswer((_) async => const Right(true));
      },
      build: buildBloc,
      act: (bloc) => bloc.add(const AuthenticationStatusChecked()),
      expect: () => [
        const AuthenticationState(status: AuthenticationStatus.undetermined),
        const AuthenticationState(
          status: AuthenticationStatus.userDataToBeFetched,
        ),
      ],
    );

    blocTest<AuthenticationBloc, AuthenticationState>(
      'emits [undetermined, userDataToBeFetched] when authStatus is false (token exists)',
      setUp: () {
        when(
          () => mockCheckAuthState.call(const NoParams()),
        ).thenAnswer((_) async => const Right(false));
      },
      build: buildBloc,
      act: (bloc) => bloc.add(const AuthenticationStatusChecked()),
      expect: () => [
        const AuthenticationState(status: AuthenticationStatus.undetermined),
        const AuthenticationState(
          status: AuthenticationStatus.userDataToBeFetched,
        ),
      ],
    );
  });

  group('AuthenticationLogoutRequested', () {
    blocTest<AuthenticationBloc, AuthenticationState>(
      'emits [loading, unauthenticated] and sets flags',
      setUp: () {
        when(
          () => mockLogout.call(const NoParams()),
        ).thenAnswer((_) async => const Right(null));
      },
      build: buildBloc,
      act: (bloc) => bloc.add(
        const AuthenticationLogoutRequested(phoneNumber: '1234567890'),
      ),
      expect: () => [
        const AuthenticationState(status: AuthenticationStatus.loading),
        const AuthenticationState(invalidateCache: true, didLogout: true),
      ],
      verify: (_) {
        verify(() => mockLogout.call(const NoParams())).called(1);
      },
    );

    blocTest<AuthenticationBloc, AuthenticationState>(
      'propagates isUnauthorized flag on logout',
      setUp: () {
        when(
          () => mockLogout.call(const NoParams()),
        ).thenAnswer((_) async => const Right(null));
      },
      build: buildBloc,
      act: (bloc) => bloc.add(
        const AuthenticationLogoutRequested(
          phoneNumber: '1234567890',
          isUnauthorized: true,
        ),
      ),
      expect: () => [
        const AuthenticationState(status: AuthenticationStatus.loading),
        const AuthenticationState(
          invalidateCache: true,
          didLogout: true,
          isUnauthorized: true,
        ),
      ],
    );
  });

  group('Simple status events', () {
    blocTest<AuthenticationBloc, AuthenticationState>(
      'AuthenticatedStatusUpdated sets status to authenticated',
      build: buildBloc,
      act: (bloc) => bloc.add(const AuthenticatedStatusUpdated()),
      expect: () => const [
        AuthenticationState(status: AuthenticationStatus.authenticated),
      ],
    );

    blocTest<AuthenticationBloc, AuthenticationState>(
      'UserDataToBeFetchedStatusUpdated sets status and optional invalidateCache',
      build: buildBloc,
      act: (bloc) => bloc.add(
        const UserDataToBeFetchedStatusUpdated(invalidateCache: true),
      ),
      expect: () => const [
        AuthenticationState(
          status: AuthenticationStatus.userDataToBeFetched,
          invalidateCache: true,
        ),
      ],
    );
  });
}
