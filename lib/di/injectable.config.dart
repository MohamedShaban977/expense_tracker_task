// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:expense_tracker_lite/core/index.dart' as _i199;
import 'package:expense_tracker_lite/core/network/client/index.dart' as _i745;
import 'package:expense_tracker_lite/data/datasources/local/expense/expense_data_source_impl.dart'
    as _i291;
import 'package:expense_tracker_lite/data/datasources/local/locale/locale_data_source_impl.dart'
    as _i819;
import 'package:expense_tracker_lite/data/datasources/remote/auth/auth_data_source_impl.dart'
    as _i670;
import 'package:expense_tracker_lite/data/index.dart' as _i39;
import 'package:expense_tracker_lite/data/repositories/auth_repository_impl.dart'
    as _i91;
import 'package:expense_tracker_lite/data/repositories/expense_repository_impl.dart'
    as _i1055;
import 'package:expense_tracker_lite/data/repositories/locale_repository_impl.dart'
    as _i232;
import 'package:expense_tracker_lite/di/app_module_registerer.dart' as _i280;
import 'package:expense_tracker_lite/di/external_modules_registerer.dart'
    as _i54;
import 'package:expense_tracker_lite/domain/index.dart' as _i892;
import 'package:expense_tracker_lite/domain/repositories/auth_repository.dart'
    as _i433;
import 'package:expense_tracker_lite/domain/repositories/locale_repository.dart'
    as _i459;
import 'package:expense_tracker_lite/domain/repositories/storage_repo.dart'
    as _i425;
import 'package:expense_tracker_lite/domain/usecases/auth/check_auth_state_use_case.dart'
    as _i241;
import 'package:expense_tracker_lite/domain/usecases/auth/logout_use_case.dart'
    as _i94;
import 'package:expense_tracker_lite/domain/usecases/expense/add_expense_use_case.dart'
    as _i1048;
import 'package:expense_tracker_lite/domain/usecases/expense/delete_expense_use_case.dart'
    as _i133;
import 'package:expense_tracker_lite/domain/usecases/expense/get_all_expenses_use_case.dart'
    as _i25;
import 'package:expense_tracker_lite/domain/usecases/locale/change_locale_use_case.dart'
    as _i680;
import 'package:expense_tracker_lite/domain/usecases/locale/get_locale_use_case.dart'
    as _i392;
import 'package:expense_tracker_lite/presentation/pages/add_expense/bloc/expense/expense_bloc.dart'
    as _i435;
import 'package:expense_tracker_lite/presentation/pages/app_view/bloc/authentication/authentication_bloc.dart'
    as _i535;
import 'package:expense_tracker_lite/presentation/pages/app_view/bloc/locale/locale_bloc.dart'
    as _i121;
import 'package:expense_tracker_lite/presentation/pages/app_view/bloc/timer/timer_bloc.dart'
    as _i232;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final externalModulesRegisterer = _$ExternalModulesRegisterer();
    final appModulesRegisterer = _$AppModulesRegisterer();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => externalModulesRegisterer.prefs(),
      preResolve: true,
    );
    gh.factory<_i232.TimerBloc>(() => _i232.TimerBloc());
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => externalModulesRegisterer.secureStorage,
    );
    gh.lazySingleton<_i745.NetworkManager>(
      () => externalModulesRegisterer.networkManager,
    );
    gh.lazySingleton<_i425.StorageRepo>(
      () => appModulesRegisterer.sharedPreferencesRepoImpl,
      instanceName: 'SharedPreferencesRepoImpl',
    );
    gh.lazySingleton<_i39.AuthDataSource>(
      () => _i670.AuthDataSourceImpl(network: gh<_i199.NetworkManager>()),
    );
    gh.lazySingleton<_i425.StorageRepo>(
      () => appModulesRegisterer.secureStorageRepoImpl,
      instanceName: 'SecureStorageRepoImpl',
    );
    gh.factory<_i39.ExpenseLocalDataSource>(
      () => const _i291.ExpenseLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i892.AuthRepository>(
      () => _i91.AuthRepositoryImpl(
        authDataSource: gh<_i39.AuthDataSource>(),
        storageRepo: gh<_i892.StorageRepo>(
          instanceName: 'SharedPreferencesRepoImpl',
        ),
      ),
    );
    gh.factory<_i39.LocaleDataSource>(
      () => _i819.LocaleDataSourceImpl(
        storageRepo: gh<_i892.StorageRepo>(
          instanceName: 'SharedPreferencesRepoImpl',
        ),
      ),
    );
    gh.factory<_i892.ExpenseRepository>(
      () => _i1055.ExpenseRepositoryImpl(
        localDataSource: gh<_i39.ExpenseLocalDataSource>(),
      ),
    );
    gh.factory<_i25.GetAllExpensesUseCase>(
      () => _i25.GetAllExpensesUseCase(gh<_i892.ExpenseRepository>()),
    );
    gh.factory<_i1048.AddExpenseUseCase>(
      () => _i1048.AddExpenseUseCase(gh<_i892.ExpenseRepository>()),
    );
    gh.factory<_i133.DeleteExpenseUseCase>(
      () => _i133.DeleteExpenseUseCase(gh<_i892.ExpenseRepository>()),
    );
    gh.lazySingleton<_i94.LogoutUseCase>(
      () => _i94.LogoutUseCase.withDefaultAnalyticsTools(
        authRepository: gh<_i433.AuthRepository>(),
      ),
    );
    gh.lazySingleton<_i241.CheckAuthStateUseCase>(
      () => _i241.CheckAuthStateUseCase(
        authRepository: gh<_i433.AuthRepository>(),
      ),
    );
    gh.factory<_i892.LocaleRepository>(
      () => _i232.LocaleRepositoryImpl(
        localeDataSource: gh<_i39.LocaleDataSource>(),
      ),
    );
    gh.lazySingleton<_i535.AuthenticationBloc>(
      () => _i535.AuthenticationBloc(
        checkAuthStateUseCase: gh<_i241.CheckAuthStateUseCase>(),
        logoutUseCase: gh<_i94.LogoutUseCase>(),
      ),
    );
    gh.factory<_i435.ExpenseBloc>(
      () => _i435.ExpenseBloc(
        addExpense: gh<_i892.AddExpenseUseCase>(),
        getAllExpenses: gh<_i892.GetAllExpensesUseCase>(),
        deleteExpense: gh<_i892.DeleteExpenseUseCase>(),
      ),
    );
    gh.factory<_i680.ChangeLocaleUseCase>(
      () => _i680.ChangeLocaleUseCase(
        localeRepository: gh<_i459.LocaleRepository>(),
      ),
    );
    gh.factory<_i392.GetLocaleUseCase>(
      () => _i392.GetLocaleUseCase(
        localeRepository: gh<_i459.LocaleRepository>(),
      ),
    );
    gh.factory<_i121.LocaleBloc>(
      () => _i121.LocaleBloc(
        changeLocaleUseCase: gh<_i892.ChangeLocaleUseCase>(),
        getLocaleUseCase: gh<_i892.GetLocaleUseCase>(),
      ),
    );
    return this;
  }
}

class _$ExternalModulesRegisterer extends _i54.ExternalModulesRegisterer {}

class _$AppModulesRegisterer extends _i280.AppModulesRegisterer {}
