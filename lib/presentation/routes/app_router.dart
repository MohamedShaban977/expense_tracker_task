import 'dart:async';

import 'package:expense_tracker_lite/presentation/index.dart';
import 'package:expense_tracker_lite/presentation/pages/home/home_page.dart';
import 'package:expense_tracker_lite/presentation/pages/invalid_route/invalid_route_error_page.dart';
import 'package:expense_tracker_lite/presentation/pages/login/login_page.dart';
import 'package:expense_tracker_lite/presentation/pages/navigation_container/navigation_container_page.dart';
import 'package:expense_tracker_lite/presentation/pages/splash/splash_page.dart';
import 'package:expense_tracker_lite/presentation/pages/wallet/wallet_page.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'RootNavigatorKey',
);

final GlobalKey<NavigatorState> _navContainerNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'navContainerNavigatorKey');

/// Contains all of the app routes configurations
class AppRouter {
  static final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    debugLogDiagnostics: kDebugMode,
    initialLocation: AppRoutes.splash.path,
    routes: _appRoutes,
    redirect: _handleRedirections,
    errorPageBuilder: (context, state) {
      return MaterialPage(
        key: state.pageKey,
        name: state.fullPath,
        child: const InvalidRouteErrorPage(),
      );
    },
  );

  /// Contains all the app routes
  static final _appRoutes = [
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      name: AppRoutes.splash.name,
      path: AppRoutes.splash.path,
      pageBuilder: (context, state) => MaterialPage(
        name: state.fullPath,
        key: state.pageKey,
        child: const SplashPage(),
      ),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      name: AppRoutes.login.name,
      path: AppRoutes.login.path,
      pageBuilder: (context, state) {
        changeStatusBarBrightness(Brightness.dark);
        return MaterialPage(
          name: state.fullPath,
          key: state.pageKey,
          child: const LoginPage(),
        );
      },
    ),

    ShellRoute(
      navigatorKey: _navContainerNavigatorKey,
      parentNavigatorKey: rootNavigatorKey,
      pageBuilder: (context, state, child) {
        changeStatusBarBrightness(Brightness.light);

        return NoTransitionPage(
          name: state.fullPath,
          key: state.pageKey,
          child: NavigationContainerPage(
            selectedTab: state.matchedLocation,
            tabWidget: child,
          ),
        );
      },
      routes: [
        GoRoute(
          name: BottomNavTabs.main.path,
          path: BottomNavTabs.main.fullPath,
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          name: BottomNavTabs.wallet.path,
          path: BottomNavTabs.wallet.fullPath,
          builder: (context, state) => const WalletPage(),
        ),
        GoRoute(
          name: BottomNavTabs.dataBar.path,
          path: BottomNavTabs.dataBar.fullPath,
          builder: (context, state) => const WalletPage(),
        ),
        GoRoute(
          name: BottomNavTabs.addExpense.path,
          path: BottomNavTabs.addExpense.fullPath,
          builder: (context, state) => const AddExepensePage(),
        ),
        GoRoute(
          name: BottomNavTabs.profile.path,
          path: BottomNavTabs.profile.fullPath,
          builder: (context, state) => const WalletPage(),
        ),
      ],
    ),
  ];

  /// Changes the status bar color to transparent and the icon color to dark
  static void changeStatusBarBrightness(Brightness brightness) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: brightness,
      ),
    );
  }

  static FutureOr<String?> _handleRedirections(
    BuildContext context,
    GoRouterState state,
  ) {
    if (_isRedirectedFromDeepLink(state)) {
      final routerDelegate = AppRouter.router.routerDelegate;

      return routerDelegate.currentConfiguration.uri.path.isEmpty
          ? AppRoutes.splash.path
          : routerDelegate.currentConfiguration.uri.path;
    }

    final isAuthenticated = context.read<AuthenticationBloc>().state.isAuthed;
    final location = AppRoutes.routeFromPath(
      state.fullPath ?? state.matchedLocation,
    );

    if (_requiresAuthentication(location, isAuthenticated)) {
      return AppRoutes.login.path;
    }

    if (_isPreAuthRoute(location, isAuthenticated)) {
      return BottomNavTabs.main.fullPath;
    }

    return null;
  }

  static bool _isRedirectedFromDeepLink(GoRouterState state) =>
      state.uri.scheme.contains('https') || state.uri.scheme.contains('http');

  static bool _requiresAuthentication(
    AppRoutes? location,
    bool isAuthenticated,
  ) => location?.isAuthorizationRequired == true && !isAuthenticated;

  static bool _isPreAuthRoute(AppRoutes? location, bool isAuthenticated) =>
      AppRoutes.preAuthRoutes.contains(location) && isAuthenticated;
}

extension RouterHelper on GoRouter {
  bool isCurrentRoute(AppRoutes route) => currentRoute == route;

  AppRoutes? get currentRoute => AppRoutes.routeFromPath(location());

  /// Workaround for the [GoRouter] issue with the [RouteMatchList] not being
  /// updated when the route changes inside a [BlocListener].
  String location() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;

    return matchList.uri.toString();
  }

  void toHomePage() => goNamed(BottomNavTabs.main.path);
}
