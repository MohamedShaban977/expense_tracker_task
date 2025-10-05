import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/gen/index.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SplashContent());
  }
}

class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Splash Screen',
        style: context.headlineMedium?.copyWith(
          color: ColorName.colorPrimaryDark,
        ),
      ),
    );
  }
}
