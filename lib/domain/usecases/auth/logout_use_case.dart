import 'package:expense_tracker_lite/core/utils/result_type.dart';
import 'package:expense_tracker_lite/domain/base/usecase.dart';
import 'package:expense_tracker_lite/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class LogoutUseCase implements UseCase<void, NoParams> {
  LogoutUseCase({required this.authRepository});

  @factoryMethod
  factory LogoutUseCase.withDefaultAnalyticsTools({
    required AuthRepository authRepository,
  }) => LogoutUseCase(authRepository: authRepository);

  final AuthRepository authRepository;

  @override
  FutureResult<void> call(NoParams params) => authRepository.logout();
}
