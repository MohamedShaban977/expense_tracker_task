import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/data/index.dart';
import 'package:expense_tracker_lite/domain/index.dart';

import 'package:injectable/injectable.dart';

@Injectable(as: LocaleRepository)
class LocaleRepositoryImpl implements LocaleRepository {
  LocaleRepositoryImpl({required this.localeDataSource});

  final LocaleDataSource localeDataSource;

  @override
  FutureResult<void> changeLocale({
    required String locale,
    required bool updateRemote,
  }) async {
    try {
      await localeDataSource.changeLocale(locale: locale);

      return const Right(null);
    } catch (e) {
      return const Left(AppCacheException());
    }
  }

  @override
  Future<Either<AppException, String?>> getLocale() async {
    try {
      final locale = await localeDataSource.getLocale();

      return Right(locale);
    } catch (e) {
      return const Left(AppCacheException());
    }
  }
}
