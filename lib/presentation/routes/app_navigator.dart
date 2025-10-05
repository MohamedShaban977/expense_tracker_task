import 'package:expense_tracker_lite/presentation/routes/app_routes.dart';
import 'package:expense_tracker_lite/presentation/routes/bottom_nav_tabs.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// The navigator that is used to navigate to the pages of the app.
///
/// You can access the [AppNavigator] instance by using the [context] of
/// the widget.
///
/// example:
/// ```dart
/// context.nav.toMapSearchPage(MapSearchPageArgs());
/// ```
abstract class AppNavigator {
  /// Pushes the [NavigationContainerPage] to the stack.
  void toHomePage({BottomNavTabs selectedTab = BottomNavTabs.main});

  /// Pushes the [LoginPage] to the stack
  void toLoginPage();

  /// Pushes the [ProfilePage] to the stack
  void toProfilePage();
}

class AppNavigatorImpl implements AppNavigator {
  const AppNavigatorImpl(this.context);

  final BuildContext context;
  @override
  void toLoginPage() => context.pushNamed(AppRoutes.login.name);

  @override
  void toHomePage({BottomNavTabs selectedTab = BottomNavTabs.main}) =>
      context.goNamed(selectedTab.path);

  @override
  void toProfilePage() => context.pushNamed(AppRoutes.profile.name);

  // Future<T?> _guardRoute<T>(
  //   AppRoutes route, {
  //   Map<String, String> pathParameters = const {},
  //   Object? extra,
  // }) async {
  //   if (!context.read<AuthenticationBloc>().state.isAuthed) {
  //     _onNonAuthorizedAccess();
  //   } else {
  //     return await context.pushNamed<T?>(
  //       route.name,
  //       pathParameters: pathParameters,
  //       extra: extra,
  //     );
  //   }

  //   return null;
  // }

  // void _onNonAuthorizedAccess() {
  //   context.nav.toLoginPage();
  // }
}
