import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension NavigationExtension on BuildContext {
  /// Makes sure that the navigation stack isn't empty before popping
  /// the current page.
  ///
  /// Returns the popped value if the navigation stack isn't empty.
  /// Otherwise, returns null.
  void safePop<T>({T? result}) {
    if (canPop()) {
      pop<T>(result);
    }
  }

  void popToRootNavigator<T>({T? result}) =>
      Navigator.of(this, rootNavigator: true).pop<T>(result);
}
