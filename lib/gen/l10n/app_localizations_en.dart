// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Expense Tracker';

  @override
  String get unknownException => 'An unknown error occurred, please try again';

  @override
  String get serverError => 'An error occurred while connecting to the server';

  @override
  String get noInternetConnection => 'No internet connection';

  @override
  String get permissionDenied => 'Permission denied';

  @override
  String get cacheException =>
      'An error occurred while reading/writing to the storage unit';

  @override
  String get connectionErrorMessage =>
      'Please make sure to activate Wi-Fi or mobile data on your phone, then try again.';

  @override
  String get unauthorizedError => 'Please login to access this page';

  @override
  String get errorOccurred => 'Error occurred';

  @override
  String get serviceIsDisabled =>
      'The service is currently unavailable, please try again later';
}
