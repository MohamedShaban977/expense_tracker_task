import 'package:expense_tracker_lite/core/extensions/ui_extensions.dart';
import 'package:expense_tracker_lite/gen/index.dart';
import 'package:expense_tracker_lite/presentation/routes/navigation_helpers.dart';
import 'package:expense_tracker_lite/presentation/widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InvalidRouteErrorPage extends StatelessWidget {
  const InvalidRouteErrorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorName.colorCard,
        leading: const BackButton(),
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppImageWidget(url: Assets.icons.homeTapIcon, width: 200.w),
            SizedBox(height: 50.h),
            Text('Page Not Found', style: context.titleSmall),
            SizedBox(height: 20.h),
            SizedBox(
              width: 230.w,
              child: ElevatedButton(
                onPressed: () => context.nav.toHomePage(),
                child: const Text('Go to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
