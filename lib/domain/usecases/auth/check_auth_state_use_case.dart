import 'package:expense_tracker_lite/core/utils/result_type.dart';
import 'package:expense_tracker_lite/domain/base/usecase.dart';
import 'package:expense_tracker_lite/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class CheckAuthStateUseCase implements UseCase<bool?, NoParams> {
  CheckAuthStateUseCase({required this.authRepository});

  final AuthRepository authRepository;

  @override
  FutureResult<bool?> call(NoParams params) {
    return authRepository.checkAuthState();
  }
}
