
# Expense Tracker Lite

Comprehensive documentation for the project, explaining technical details, structure, BLoC, tests, and generated files.

## Overview and Project Goal

A simple Flutter application for tracking expenses locally using Hive, with organized layers (Domain/Data/Presentation), state management using BLoC, and localization support.

## Tech Stack

- Flutter + Dart
- BLoC (bloc, flutter_bloc) for state management
- Hive for local data storage
- SharedPreferences via the `StorageRepo` interface for Locale
- dartz Either for result types: `Result<T>` and `FutureResult<T>`
- injectable + get_it for Dependency Injection
- mocktail for testing with manual mocks

## Folder Structure

Key paths:

- lib/
  - core/: constants, errors, general utilities
        - error/app_exception.dart: unified error encoding across layers
        - utils/result_type.dart: defines `Result<T>` and `FutureResult<T>`
        - enums/supported_locales.dart: supported locales + conversions
        - locale/locale_constants.dart: default language `kDefaultLanguage` and `supportedLocale` list
        - utils/current_locale_state.dart: current locale state (Singleton)
    - data/: models, data sources, repositories
      - models/expense_model.dart: expense model + manual Hive adapter
        - datasources/local/expense/...: local data source for expenses (Hive)
        - datasources/local/locale/...: local data source for locale using `StorageRepo`
        - repositories/expense_repository_impl.dart: expense repository implementation
        - repositories/locale_repository_impl.dart: locale repository implementation
    - domain/: repository interfaces + UseCases
      - repositories/expense_repository.dart: repository interface
      - usecases/expense/{add,delete,get_all}_expense_use_case.dart
      - usecases/locale/{change_locale_use_case.dart, get_locale_use_case.dart}
      - base/usecase.dart: UseCase interface + `NoParams`
    - presentation/: BLoC and UI
      - pages/app_view/bloc/authentication/*: AuthenticationBloc + Events/State
      - pages/app_view/bloc/locale/*: LocaleBloc + Events/State
      - pages/add_expense/bloc/expense/*: ExpenseBloc

- test/: unit tests for each layer
  - presentation: BLoC tests (authentication, locale, expense)
  - data: data sources and repositories tests
  - domain: UseCases tests

## Architecture: Clean-ish Layers

- Domain: Contains interfaces (Repositories) and UseCases. Does not depend on UI or storage.
- Data: Implements interfaces via data sources (Hive/SharedPreferences), converts errors to `AppException`, and returns `Either`.
- Presentation: State management using BLoC, clear events/states, and interaction with UseCases.

### Core Concepts

- Result types:
  - `typedef Result<T> = Either<AppException, T>;`
  - `typedef FutureResult<T> = Future<Either<AppException, T>>;`
- AppException:
  - Unified error layer (e.g., `AppUnexpectedException`, `AppCacheException`)
  - `fromException` function to convert any Exception to `AppException`
- BlocStatus:
  - General BLoC status: `initial`, `success`, `failure`, `loading`, etc.

## BLoCs

### AuthenticationBloc

- File: `lib/presentation/pages/app_view/bloc/authentication/authentication_bloc.dart`
- Events:
  - `AuthenticationStatusChecked`: checks authentication status via `CheckAuthStateUseCase`
  - `AuthenticationLogoutRequested`: executes `LogoutUseCase` and sets state to `unauthenticated`
  - `AuthenticatedStatusUpdated`: sets state to `authenticated`
  - `UserDataToBeFetchedStatusUpdated`: sets to `userDataToBeFetched` with `invalidateCache`
- State: `AuthenticationState` contains:
  - `status: AuthenticationStatus` (`undetermined`, `unauthenticated`, `userDataToBeFetched`, `authenticated`, `loading`)
  - Flags: `invalidateCache`, `didLogout`, `isUnauthorized`

### LocaleBloc

- File: `lib/presentation/pages/app_view/bloc/locale/locale_bloc.dart`
- Events:
  - `LocaleChangedEvent(locale, isAuthenticated)`: stores locale via `ChangeLocaleUseCase` and updates `CurrentLocaleState`
  - `LocaleCachedRequestedEvent`: fetches cached locale via `GetLocaleUseCase` and updates state and Singleton
- State: `LocaleState(locale, status)` with `isRtl` to check if the language is RTL (Arabic is RTL)

### ExpenseBloc

- File: `lib/presentation/pages/add_expense/bloc/expense/expense_bloc.dart`
- Events: `LoadExpensesEvent`, `AddExpenseEvent(ExpenseModel)`, `DeleteExpenseEvent(String)`
- State: `ExpenseState` contains a list of `expenses`, `status`, and an error message if needed

## UseCases (Domain)

- `AddExpenseUseCase(ExpenseRepository)`: calls `repository.addExpense(expense)` and returns `FutureResult<bool>`
- `DeleteExpenseUseCase(ExpenseRepository)`: calls `repository.deleteExpense(id)` and returns `FutureResult<bool>`
- `GetAllExpensesUseCase(ExpenseRepository)`: calls `repository.getAllExpenses()` and returns `FutureResult<List<ExpenseModel>>`
- `ChangeLocaleUseCase(LocaleRepository)`: changes locale (locally and possibly remotely) via `LocaleParams`
- `GetLocaleUseCase(LocaleRepository)`: fetches stored locale

## Data Layer

- ExpenseLocalDataSourceImpl (Hive):
  - Open box, add/delete, fetch all, close box, and return appropriate results
- LocaleDataSourceImpl (StorageRepo):
  - `write(StorageKeys.locale, value: locale)` and `read(StorageKeys.locale)`
- ExpenseRepositoryImpl:
  - Wraps calls and converts exceptions to `Left(AppException)`, otherwise returns `Right(result)`
- LocaleRepositoryImpl:
  - Wraps locale change/fetch operations and returns either `Right` or `Left(AppCacheException)`

## Unit Tests

- Preferred mock style: `class MockX extends Mock implements X {}` using mocktail.
- Presentation/BLoC:
  - `authentication_bloc_test.dart`: covers status check, logout, and simple state updates
  - `locale_bloc_test.dart`: covers locale change and fetching from cache, with `CurrentLocaleState` verification
  - `expense_bloc_test.dart`: covers loading/adding/deleting expenses
- Data:
  - `expense_local_data_source_impl_test.dart`: uses real Hive with a temp folder + registers `ExpenseAdapter`
  - `locale_data_source_impl_test.dart`: uses `MockStorageRepo` to verify correct key read/write
  - `expense_repository_impl_test.dart`: covers success/failure paths and `Either` returns
  - `locale_repository_impl_test.dart`: covers locale change/fetch success/failure
- Domain/UseCases:
  - `add_expense_use_case_test.dart`: `Right(true)` and `Left(AppUnexpectedException)`
  - `delete_expense_use_case_test.dart`: similar to add but with id
  - `get_all_expenses_use_case_test.dart`: returns list or error

## Generated Files

- Hive Adapter:
  - Manual adapter provided in `lib/data/models/expense_model.dart` for easier operation without build_runner
  - If you want to generate:
    - Add the required directives (`part 'expense_model.g.dart';`) and proper definitions
    - Then run:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

- injectable (if used with code generation):
  - Usually files like `*.config.dart` are generated to register DI
  - Same build_runner command as above

## Dependency Injection

- UseCases are passed to BLoC via constructor, and repositories are injected into UseCases via `injectable`.
- Examples:
  - `@injectable class AddExpenseUseCase implements UseCase<bool, ExpenseModel> { ... }`
  - `@lazySingleton class AuthenticationBloc extends Bloc<...> { ... }`

## Local Storage (Hive)

- Uses Hive to store the `ExpenseModel` locally.
- Manual adapter provided to avoid code generation steps.
- To try: open the app and add an expense from the add screen.

## Important Commands

Build, run, and test commands:

```bash
# Install packages
flutter pub get

# Generate files (Hive/Injectable)
flutter pub run build_runner build --delete-conflicting-outputs

# Run all tests
flutter test

# Run a specific test file
flutter test test/presentation/pages/app_view/bloc/locale/locale_bloc_test.dart
```

## Notes

- Under null-safety, using mockito may cause issues (like "Cannot call `when` within a stub response"); thus, mocktail and manual mocks are used.
- To avoid `any()` issues with null-safety, use actual values or `registerFallbackValue` for passed types.

## Quick Map of Key Files

- BLoC:
  - `AuthenticationBloc`: `lib/presentation/pages/app_view/bloc/authentication/authentication_bloc.dart`
  - `LocaleBloc`: `lib/presentation/pages/app_view/bloc/locale/locale_bloc.dart`
  - `ExpenseBloc`: `lib/presentation/pages/add_expense/bloc/expense/expense_bloc.dart`
- UseCases:
  - `AddExpenseUseCase`: `lib/domain/usecases/expense/add_expense_use_case.dart`
  - `DeleteExpenseUseCase`: `lib/domain/usecases/expense/delete_expense_use_case.dart`
  - `GetAllExpensesUseCase`: `lib/domain/usecases/expense/get_all_expenses_use_case.dart`
  - `ChangeLocaleUseCase`: `lib/domain/usecases/locale/change_locale_use_case.dart`
  - `GetLocaleUseCase`: `lib/domain/usecases/locale/get_locale_use_case.dart`
- Data:
  - `ExpenseRepositoryImpl`: `lib/data/repositories/expense_repository_impl.dart`
  - `LocaleRepositoryImpl`: `lib/data/repositories/locale_repository_impl.dart`
  - `ExpenseLocalDataSourceImpl`: `lib/data/datasources/local/expense/...`
  - `LocaleDataSourceImpl`: `lib/data/datasources/local/locale/...`
