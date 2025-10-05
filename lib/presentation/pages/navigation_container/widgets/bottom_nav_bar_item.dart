import 'package:expense_tracker_lite/core/extensions/ui_extensions.dart';
import 'package:expense_tracker_lite/core/network/utils/dimens.dart';
import 'package:expense_tracker_lite/gen/index.dart';
import 'package:expense_tracker_lite/presentation/widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomNavBarItem<T extends Enum> extends StatelessWidget {
  const BottomNavBarItem({
    super.key,
    required this.value,
    required this.selectedTab,
    required this.icon,
    required this.onTap,
    required this.values,
  });

  final T value;
  final T selectedTab;
  final String icon;
  final void Function(T value) onTap;
  final List<T> values;

  bool get isSelected => value == selectedTab;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // HapticFeedback.lightImpact();
        onTap(value);
      },
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      child: SizedBox(
        width: context.width / values.length,
        height: Dimens.bottomNavBarHeight,
        child: Stack(
          children: [
            Positioned.fill(
              child: Align(
                alignment: Alignment.topCenter,
                child: isSelected
                    ? Container(
                        height: Dimens.bottomNavBarPageIndicatorHeight,
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      )
                    : Container(),
              ),
            ),
            const SizedBox(height: Dimens.bottomNavBarHeight / 6),
            Center(
              child: AppImageWidget(
                url: icon,
                color: isSelected ? ColorName.colorPrimary : ColorName.iconGray,
                height: 20.r,
                width: 20.r,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
