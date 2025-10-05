import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/gen/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTheme {
  final primaryColor = ColorName.colorPrimary;
  final textPrimary = ColorName.textPrimary;
  static const String fontFamily = 'Poppins';
  final Color bottomNavColor = ColorName.colorCard;

  Color get selectedColor => primaryColor;

  AppTheme._internal();

  static final AppTheme instance = AppTheme._internal();

  ThemeData build(bool isArabic) {
    final currentFontFamily = isArabic
        ? AppTheme.fontFamily
        : AppTheme.fontFamily;

    return ThemeData(
      useMaterial3: true,
      primaryColor: primaryColor,
      appBarTheme: appBarTheme(currentFontFamily),
      textTheme: textTheme,
      floatingActionButtonTheme: floatingActionButtonThemeData,
      fontFamily: currentFontFamily,
      progressIndicatorTheme: ProgressIndicatorThemeData(color: selectedColor),
      datePickerTheme: DatePickerThemeData(
        headerHeadlineStyle: TextStyle(
          fontSize: 25.sp,
          fontWeight: FontWeights.bold.weight,
        ),
      ),
    );
  }

  AppBarTheme appBarTheme(String fontFamily) => AppBarTheme(
    color: Colors.transparent,
    centerTitle: true,
    elevation: 0,
    scrolledUnderElevation: 0,
    systemOverlayStyle: SystemUiOverlayStyle.dark,
    titleTextStyle: TextStyle(
      fontSize: 16.sp,
      color: textPrimary,
      fontFamily: fontFamily,
      fontWeight: FontWeights.regular.weight,
    ),
  );

  TextTheme get textTheme => TextTheme(
    bodySmall: TextStyle(
      fontSize: 12.sp,
      fontWeight: FontWeights.regular.weight,
    ),
    bodyMedium: TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeights.regular.weight,
    ),
    bodyLarge: TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeights.regular.weight,
    ),
    labelSmall: TextStyle(
      fontSize: 12.sp,
      fontWeight: FontWeights.medium.weight,
    ),
    labelMedium: TextStyle(
      fontSize: 14.sp,
      fontWeight: FontWeights.medium.weight,
    ),
    labelLarge: TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeights.medium.weight,
    ),
    titleSmall: TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeights.semiBold.weight,
    ),
    titleMedium: TextStyle(
      fontSize: 18.sp,
      fontWeight: FontWeights.semiBold.weight,
    ),
    titleLarge: TextStyle(
      fontSize: 20.sp,
      fontWeight: FontWeights.semiBold.weight,
    ),
    headlineSmall: TextStyle(
      fontSize: 28.sp,
      fontWeight: FontWeights.bold.weight,
    ),
    headlineMedium: TextStyle(
      fontSize: 35.sp,
      fontWeight: FontWeights.bold.weight,
    ),
    headlineLarge: TextStyle(
      fontSize: 45.sp,
      fontWeight: FontWeights.bold.weight,
    ),
    displaySmall: TextStyle(
      fontSize: 9.sp,
      fontWeight: FontWeights.semiBold.weight,
    ),
  );

  FloatingActionButtonThemeData get floatingActionButtonThemeData =>
      FloatingActionButtonThemeData(
        shape: const CircleBorder(),
        backgroundColor: primaryColor,
      );

  BottomNavigationBarThemeData get bottomNavigationBarTheme =>
      BottomNavigationBarThemeData(
        backgroundColor: bottomNavColor,
        selectedLabelStyle: textTheme.labelSmall?.copyWith(
          color: selectedColor,
        ),
        unselectedLabelStyle: textTheme.bodySmall?.copyWith(
          color: ColorName.textHint,
        ),
        selectedItemColor: selectedColor,
        unselectedItemColor: ColorName.textHint,
      );
}
