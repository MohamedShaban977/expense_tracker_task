import 'package:expense_tracker_lite/presentation/pages/navigation_container/widgets/bottom_nav_bar.dart';
import 'package:expense_tracker_lite/presentation/routes/bottom_nav_tabs.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class NavigationContainerPage extends HookWidget {
  const NavigationContainerPage({
    super.key,
    required this.selectedTab,
    required this.tabWidget,
  });

  final Widget tabWidget;
  final String selectedTab;

  BottomNavTabs get _selectedTab => BottomNavTabs.tabFromPath(selectedTab);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Scaffold(
          body: tabWidget,
          bottomNavigationBar: BottomNavBar(selectedTab: _selectedTab),
        ),
      ),
    );
  }
}
