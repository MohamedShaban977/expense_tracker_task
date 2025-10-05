import 'package:expense_tracker_lite/core/data/expense_hive_repository.dart';
import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/data/models/expense_model.dart';
import 'package:expense_tracker_lite/di/injectable.dart';
import 'package:expense_tracker_lite/domain/index.dart';
import 'package:expense_tracker_lite/presentation/index.dart';
import 'package:expense_tracker_lite/presentation/pages/add_expense/bloc/expense/expense_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(ExpenseAdapter());
  // Pre-open the expenses box so it's ready when the UI starts.
  await Hive.openBox<ExpenseModel>(ExpenseHiveRepository.boxName);
  Bloc.observer = AppBlocObserver();

  Environments.current = Environments.development;

  await configureDependencies();

  /// Configure the network layer.
  configureNetworkLayer();

  await Future.wait([
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]),
    clearSharedPrefsIfFirstLaunch(),
  ]);

  runApp(const MyApp());
}

void configureNetworkLayer() {
  di<NetworkManager>().configure(GlobalNetworkConfig());
}

Future<void> clearSharedPrefsIfFirstLaunch() async {
  await di<StorageRepo>(instanceName: 'SecureStorageRepoImpl').clear();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LocaleBloc>(
          create: (context) =>
              di<LocaleBloc>()..add(LocaleCachedRequestedEvent()),
        ),
        BlocProvider<ExpenseBloc>(
          create: (context) => di<ExpenseBloc>()..add(LoadExpensesEvent()),
        ),
        BlocProvider(create: (context) => di<TimerBloc>()),
        BlocProvider.value(
          value: di<AuthenticationBloc>()
            ..add(const UserDataToBeFetchedStatusUpdated()),
        ),
        // BlocProvider.value(value: di<UserBloc>()),
      ],
      child: const AppView(),
    );
  }
}
