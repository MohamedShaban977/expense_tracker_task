import 'package:expense_tracker_lite/gen/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

extension LocalizationExtension on BuildContext {
  /// Returns an instance of AppLocalizations to access the localized strings.
  AppLocalizations get tr => AppLocalizations.of(this)!;
}
