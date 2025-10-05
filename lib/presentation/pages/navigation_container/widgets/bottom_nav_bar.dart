import 'package:expense_tracker_lite/core/network/utils/dimens.dart';
import 'package:expense_tracker_lite/gen/assets.gen.dart';
import 'package:expense_tracker_lite/gen/colors.gen.dart';
import 'package:expense_tracker_lite/presentation/pages/navigation_container/widgets/bottom_nav_bar_item.dart';
import 'package:expense_tracker_lite/presentation/routes/bottom_nav_tabs.dart';
import 'package:expense_tracker_lite/presentation/routes/navigation_helpers.dart';
import 'package:expense_tracker_lite/presentation/widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key, required this.selectedTab});

  final BottomNavTabs selectedTab;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: BottomAppBar(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        color: ColorName.colorCard,
        height: Dimens.bottomNavBarHeight,
        child: Row(
          children: [
            Expanded(
              child: BottomNavBarItem<BottomNavTabs>(
                key: const ValueKey(BottomNavTabs.main),
                value: BottomNavTabs.main,
                selectedTab: selectedTab,
                icon: BottomNavTabs.main.icon,
                values: BottomNavTabs.values,
                onTap: (value) => context.nav.toHomePage(selectedTab: value),
              ),
            ),
            Expanded(
              child: BottomNavBarItem<BottomNavTabs>(
                key: const ValueKey(BottomNavTabs.dataBar),
                value: BottomNavTabs.dataBar,
                selectedTab: selectedTab,
                icon: BottomNavTabs.dataBar.icon,
                values: BottomNavTabs.values,
                onTap: (value) => context.nav.toHomePage(selectedTab: value),
              ),
            ),
            FloatingAddButton(
              isSelected: selectedTab == BottomNavTabs.addExpense,
            ),
            Expanded(
              child: BottomNavBarItem<BottomNavTabs>(
                key: const ValueKey(BottomNavTabs.wallet),
                value: BottomNavTabs.wallet,
                selectedTab: selectedTab,
                icon: BottomNavTabs.wallet.icon,
                values: BottomNavTabs.values,
                onTap: (value) => context.nav.toHomePage(selectedTab: value),
              ),
            ),
            Expanded(
              child: BottomNavBarItem<BottomNavTabs>(
                key: const ValueKey(BottomNavTabs.profile),
                value: BottomNavTabs.profile,
                selectedTab: selectedTab,
                icon: BottomNavTabs.profile.icon,
                values: BottomNavTabs.values,
                onTap: (value) => context.nav.toHomePage(selectedTab: value),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FloatingAddButton extends StatelessWidget {
  const FloatingAddButton({super.key, required this.isSelected});
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      width: 40.w,
      child: FloatingActionButton(
        elevation: 1,
        backgroundColor: isSelected
            ? ColorName.colorPrimary
            : ColorName.colorCard,
        onPressed: () =>
            context.nav.toHomePage(selectedTab: BottomNavTabs.addExpense),
        shape: const CircleBorder(),
        child: AppImageWidget(
          url: Assets.icons.addTapIcon,
          color: isSelected ? ColorName.colorCard : ColorName.iconGray,
        ),
      ),
    );
  }
}
