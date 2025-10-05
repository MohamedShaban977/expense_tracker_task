import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/error/app_exception.dart';
import 'package:expense_tracker_lite/domain/base/usecase.dart';
import 'package:expense_tracker_lite/domain/repositories/locale_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangeLocaleUseCase implements UseCase<void, LocaleParams> {
  ChangeLocaleUseCase({required this.localeRepository});

  final LocaleRepository localeRepository;

  @override
  Future<Either<AppException, void>> call(LocaleParams params) {
    return localeRepository.changeLocale(
      locale: params.locale,
      updateRemote: params.updateRemote,
    );
  }
}

class LocaleParams {
  LocaleParams({required this.locale, required this.updateRemote});

  final String locale;
  final bool updateRemote;
}
