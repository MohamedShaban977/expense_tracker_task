import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/presentation/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

mixin AuthenticationHandlerMixin {
  Future<void> onAuthenticationChanges({
    required BuildContext context,
    required AuthenticationState authState,
    required GoRouter router,
  }) async {
    switch (authState.status) {
      case AuthenticationStatus.authenticated:
        router.toHomePage();
      case AuthenticationStatus.unauthenticated:
        router.goNamed(AppRoutes.login.name);

      case AuthenticationStatus.userDataToBeFetched:
        await Future.delayed(const Duration(seconds: 2), () {
          if (context.mounted) {
            context.read<TimerBloc>().add(const TimerStopped());
          }
        });
        if (context.mounted) {
          context.read<AuthenticationBloc>().add(
            const AuthenticatedStatusUpdated(),
          );
        }
      case AuthenticationStatus.loading:
        break;
      case AuthenticationStatus.undetermined:
        router.goNamed(AppRoutes.splash.name);
    }
  }
}
