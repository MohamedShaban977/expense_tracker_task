import 'package:expense_tracker_lite/gen/assets.gen.dart';
import 'package:expense_tracker_lite/presentation/routes/app_routes.dart';

/// Represents bottom navigation bar tabs.
enum BottomNavTabs {
  main(path: 'main', requireDefaultAppBar: false),
  dataBar(path: 'dataBar', requireDefaultAppBar: false),
  addExpense(path: 'addExpense'),
  wallet(requireDefaultAppBar: false, path: 'wallet'),
  profile(requireDefaultAppBar: false, path: 'profile');

  const BottomNavTabs({required this.path, this.requireDefaultAppBar = true});

  /// If true will show the default home page app bar
  final bool requireDefaultAppBar;

  /// The path of the corresponding tab.
  final String path;

  /// This is used to return the full path of the tab.
  ///
  /// Example: `home/settings`
  String get fullPath => '${AppRoutes.home.path}/$path';

  /// Returns a string of all the paths joined by a pipe.
  ///
  /// Example: `BottomNavTabs.joinedTabsPaths`
  /// returns `main|map|offers|wallet|settings`
  static String get joinedTabsPaths =>
      BottomNavTabs.values.map((e) => e.path).join('|');

  /// Returns a [BottomNavTabs] from a given path.
  ///
  /// Example: `BottomNavTabs.tabFromPath('settings')`
  /// returns `BottomNavTabs.settings`
  static BottomNavTabs tabFromPath(String path) =>
      BottomNavTabs.values.firstWhere((e) => path.contains(e.fullPath));

  String get icon {
    switch (this) {
      case BottomNavTabs.main:
        return Assets.icons.homeTapIcon;
      case BottomNavTabs.dataBar:
        return Assets.icons.dataBarIcon;
      case BottomNavTabs.addExpense:
        return Assets.icons.addTapIcon;
      case BottomNavTabs.wallet:
        return Assets.icons.walletTapIcon;
      case BottomNavTabs.profile:
        return Assets.icons.profileTapIcon;
    }
  }
}
