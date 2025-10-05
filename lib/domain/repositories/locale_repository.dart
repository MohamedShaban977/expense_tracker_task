import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/error/app_exception.dart';

abstract interface class LocaleRepository {
  Future<Either<AppException, String?>> getLocale();

  /// [updateRemote] is used to update the remote api language
  Future<Either<AppException, void>> changeLocale({
    required String locale,
    required bool updateRemote,
  });
}
