import 'package:expense_tracker_lite/core/extensions/navigation_extension.dart';
import 'package:expense_tracker_lite/presentation/routes/app_navigator.dart';
import 'package:expense_tracker_lite/presentation/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

extension NavigationHelpers on BuildContext {
  /// The navigator that is used to navigate to the pages of the app.
  ///
  /// You can access the [AppNavigator] instance by using the [context] of
  /// the widget.
  AppNavigator get nav => AppNavigatorImpl(this);

  bool isCurrentRoute(AppRoutes route) {
    try {
      return AppRoutes.routeFromPath(GoRouterState.of(this).uri.toString()) ==
          route;
    } catch (e) {
      return false;
    }
  }

  /// Pop the current route and change status bar brightness.
  void pop({Color? statusBarColor, Brightness? statusBarIconBrightness}) {
    if (statusBarColor != null) {
      SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarColor: statusBarColor,
          statusBarIconBrightness: statusBarIconBrightness,
        ),
      );
    }
    safePop();
  }

  bool isRouteInStack(String location) {
    final stack = GoRouter.of(this).routerDelegate.currentConfiguration.matches;
    for (final route in stack) {
      if (route.matchedLocation.contains(location)) {
        return true;
      }
    }

    return false;
  }
}
