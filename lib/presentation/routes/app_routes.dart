import 'package:collection/collection.dart';
import 'package:expense_tracker_lite/presentation/routes/bottom_nav_tabs.dart';

enum AppRoutes {
  splash(name: 'splash', path: '/'),

  login(name: 'login', path: '/login'),

  home(name: 'home', path: '/home', isAuthorizationRequired: true),
  profile(name: 'profile', path: '/profile', isAuthorizationRequired: true);

  const AppRoutes({
    required this.name,
    required this.path,
    this.isAuthorizationRequired = false,
  });

  /// Represents the route name
  ///
  /// Example: `AppRoutes.splash.name`
  /// Returns: 'splash'
  final String name;

  /// Represents the route path
  ///
  /// Example: `AppRoutes.splash.path`
  /// Returns: '/splash'
  final String path;

  /// Represents whether authorization required or not
  ///
  /// Example: `AppRoutes.splash.isAuthorizationRequired`
  /// Returns: false
  final bool isAuthorizationRequired;

  static List<AppRoutes> get preAuthRoutes => [login, splash];

  static List<String> get _tabsRoutes =>
      BottomNavTabs.values.map((tab) => tab.fullPath).toList();

  static AppRoutes? routeFromPath(String location) {
    if (_tabsRoutes.contains(location)) {
      return AppRoutes.home;
    }

    return AppRoutes.values.firstWhereOrNull(
      (element) => location == element.path,
    );
  }

  @override
  String toString() => name;
}
