// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'تتبع النفقات';

  @override
  String get unknownException => 'حدث خطأ ما، يرجى المحاولة مرة أخرى';

  @override
  String get serverError => 'حدث خطأ في الاتصال بالخادم';

  @override
  String get noInternetConnection => 'لا يوجد اتصال بالانترنت';

  @override
  String get permissionDenied => 'تم رفض الإذن';

  @override
  String get cacheException =>
      'حدث خطأ أثناء القراءة / الكتابة إلى وحدة التخزين';

  @override
  String get connectionErrorMessage =>
      'تأكد من تفعيل الواي فاي او بيانات الهاتف ثم أعد المحاولة مرة أخرى';

  @override
  String get unauthorizedError => 'يجب تسجيل الدخول للوصول إلى هذه الصفحة';

  @override
  String get errorOccurred => 'حدث خطأ';

  @override
  String get serviceIsDisabled => 'الخدمة معطلة حاليا، برجاء المحاولة لاحقا';
}
