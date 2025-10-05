import 'package:expense_tracker_lite/core/enums/supported_locales.dart';
import 'package:expense_tracker_lite/gen/l10n/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

const SupportedLocales kDefaultLanguage = SupportedLocales.ar;

List<Locale> supportedLocale = [
  SupportedLocales.en.toLocale,
  SupportedLocales.ar.toLocale,
];

List<LocalizationsDelegate> localizationDelegates = [
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
  DefaultCupertinoLocalizations.delegate,
  AppLocalizations.delegate,
];
