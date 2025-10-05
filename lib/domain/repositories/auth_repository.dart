import 'package:expense_tracker_lite/core/utils/result_type.dart';

abstract interface class AuthRepository {
  FutureResult<bool> login({required String email, required String password});

  FutureResult<bool?> checkAuthState();

  FutureResult<void> logout();
}
