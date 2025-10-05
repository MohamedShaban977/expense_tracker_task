import 'package:expense_tracker_lite/core/enums/supported_locales.dart';
import 'package:expense_tracker_lite/core/locale/index.dart';

final class CurrentLocaleState {
  SupportedLocales locale = kDefaultLanguage;
  static final CurrentLocaleState instance = CurrentLocaleState._internal();

  CurrentLocaleState._internal();
}
