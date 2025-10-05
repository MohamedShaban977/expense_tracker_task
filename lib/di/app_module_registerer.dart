import 'package:expense_tracker_lite/data/storage/secure_storage_repo_impl.dart';
import 'package:expense_tracker_lite/data/storage/shared_preferences_repo_impl.dart';
import 'package:expense_tracker_lite/di/injectable.dart';
import 'package:expense_tracker_lite/domain/repositories/storage_repo.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class AppModulesRegisterer {
  @named
  @LazySingleton(as: StorageRepo)
  SharedPreferencesRepoImpl get sharedPreferencesRepoImpl =>
      SharedPreferencesRepoImpl(di<SharedPreferences>());

  @named
  @LazySingleton(as: StorageRepo)
  SecureStorageRepoImpl get secureStorageRepoImpl => SecureStorageRepoImpl(
    sharedPrefs: di<SharedPreferences>(),
    storage: di<FlutterSecureStorage>(),
  );
}
