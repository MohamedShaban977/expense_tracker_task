import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/data/index.dart';
import 'package:expense_tracker_lite/domain/index.dart';

import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this.authDataSource,

    @Named.from(SharedPreferencesRepoImpl) required this.storageRepo,
  });

  final AuthDataSource authDataSource;

  final StorageRepo storageRepo;

  @override
  FutureResult<bool> login({
    required String email,
    required String password,
  }) async {
    try {
      final result = await authDataSource.login(
        email: email,
        password: password,
      );

      return Right(result ?? false);
    } catch (e) {
      return Left(AppException.fromException(e));
    }
  }

  @override
  FutureResult<bool?> checkAuthState() async {
    try {
      final result = await authDataSource.checkAuthState();

      return Right(result);
    } catch (e) {
      return const Left(AppCacheException());
    }
  }

  @override
  Future<Either<AppException, void>> logout() async {
    try {
      await authDataSource.logout();

      storageRepo.delete(StorageKeys.isLoggedIn);

      return const Right(null);
    } catch (e, stackTrace) {
      return Left(AppException.fromException(e, stackTrace));
    }
  }
}
