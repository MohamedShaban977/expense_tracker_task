import 'package:flutter/material.dart';

extension UIExtensions on BuildContext {
  /// Shorthand for getting width, height and status bar height.
  double get height => MediaQuery.sizeOf(this).height;

  double get width => MediaQuery.sizeOf(this).width;

  double get statusBarHeight => MediaQuery.viewPaddingOf(this).top;

  double get systemNavigatorHeight => MediaQuery.viewPaddingOf(this).bottom;

  bool get isTablet => MediaQuery.sizeOf(this).shortestSide >= 600;

  bool get isRtl => Directionality.of(this) == TextDirection.rtl;

  bool get isAndroid => Theme.of(this).platform == TargetPlatform.android;

  bool get isIOS => Theme.of(this).platform == TargetPlatform.iOS;

  TextDirection get textDirection => Directionality.of(this);

  /// Shorthand for getting theme.
  ThemeData get theme => Theme.of(this);

  /// Shorthand for getting text theme.
  TextTheme get textTheme => theme.textTheme;

  /// Font size: 12, weight: [FontWeights.regular]
  TextStyle? get bodySmall => theme.textTheme.bodySmall;

  /// Font size: 14, weight: [FontWeights.regular]
  TextStyle? get bodyMedium => theme.textTheme.bodyMedium;

  /// Font size: 16, weight: [FontWeights.regular]
  TextStyle? get bodyLarge => theme.textTheme.bodyLarge;

  /// Font size: 12, weight: [FontWeights.medium]
  TextStyle? get labelSmall => theme.textTheme.labelSmall;

  /// Font size: 14, weight: [FontWeights.medium]
  TextStyle? get labelMedium => theme.textTheme.labelMedium;

  /// Font size: 16, weight: [FontWeights.medium]
  TextStyle? get labelLarge => theme.textTheme.labelLarge;

  /// Font size: 16, weight: [FontWeights.semiBold]
  TextStyle? get titleSmall => theme.textTheme.titleSmall;

  /// Font size: 18, weight: [FontWeights.semiBold]
  TextStyle? get titleMedium => theme.textTheme.titleMedium;

  /// Font size: 20, weight: [FontWeights.semiBold]
  TextStyle? get titleLarge => theme.textTheme.titleLarge;

  /// Font size: 25, weight: [FontWeights.bold]
  TextStyle? get headlineSmall => theme.textTheme.headlineSmall;

  /// Font size: 35, weight: [FontWeights.bold]
  TextStyle? get headlineMedium => theme.textTheme.headlineMedium;

  /// Font size: 45, weight: [FontWeights.bold]
  TextStyle? get headlineLarge => theme.textTheme.headlineLarge;

  /// Font size: 9, weight: [FontWeights.semiBold]
  TextStyle? get displaySmall => theme.textTheme.displaySmall;

  bool get isDarkTheme => theme.brightness == Brightness.dark;
}
