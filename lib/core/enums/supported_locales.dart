import 'package:flutter/material.dart';

enum SupportedLocales {
  en(
    languageCode: 'en',
    countryCode: 'US',
    assetPath: 'assets/locale/lang_en.json',
  ),
  ar(languageCode: 'ar', assetPath: 'assets/locale/lang_ar.json');

  final String languageCode;
  final String? countryCode;
  final String assetPath;

  const SupportedLocales({
    required this.languageCode,
    this.countryCode,
    required this.assetPath,
  });

  Locale get toLocale =>
      Locale.fromSubtags(languageCode: languageCode, countryCode: countryCode);

  static SupportedLocales fromLanguageCode(String? languageCode) {
    if (languageCode == null) {
      return ar;
    }

    return SupportedLocales.values.firstWhere(
      (element) => element.languageCode == languageCode,
      orElse: () => ar,
    );
  }

  static SupportedLocales fromLocale(Locale? locale) {
    if (locale == null) {
      return ar;
    }

    return SupportedLocales.values.firstWhere(
      (element) => element.languageCode == locale.languageCode,
      orElse: () => ar,
    );
  }
}
