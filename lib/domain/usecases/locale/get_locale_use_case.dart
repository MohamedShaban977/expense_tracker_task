import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/error/app_exception.dart';
import 'package:expense_tracker_lite/domain/base/usecase.dart';
import 'package:expense_tracker_lite/domain/repositories/locale_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetLocaleUseCase implements UseCase<String?, NoParams> {
  GetLocaleUseCase({required this.localeRepository});

  final LocaleRepository localeRepository;

  @override
  Future<Either<AppException, String?>> call(NoParams params) {
    return localeRepository.getLocale();
  }
}
