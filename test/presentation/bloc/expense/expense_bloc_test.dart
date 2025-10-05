import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/error/app_exception.dart';
import 'package:expense_tracker_lite/data/models/expense_model.dart';
import 'package:expense_tracker_lite/domain/repositories/expense_repository.dart';
import 'package:expense_tracker_lite/domain/usecases/expense/add_expense_use_case.dart';
import 'package:expense_tracker_lite/domain/usecases/expense/delete_expense_use_case.dart';
import 'package:expense_tracker_lite/domain/usecases/expense/get_all_expenses_use_case.dart';
import 'package:expense_tracker_lite/presentation/base/bloc_status.dart';
import 'package:expense_tracker_lite/presentation/pages/add_expense/bloc/expense/expense_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

// Manual mock in the requested style (no @GenerateMocks)
class MockExpenseRepository extends Mock implements ExpenseRepository {}

void main() {
  test('initial state', () {
    final mockRepo = MockExpenseRepository();
    final addUseCase = AddExpenseUseCase(mockRepo);
    final getUseCase = GetAllExpensesUseCase(mockRepo);
    final deleteUseCase = DeleteExpenseUseCase(mockRepo);
    final bloc = ExpenseBloc(
      addExpense: addUseCase,
      getAllExpenses: getUseCase,
      deleteExpense: deleteUseCase,
    );
    expect(bloc.state.status, BlocStatus.initial);
    expect(bloc.state.expenses, isEmpty);
    bloc.close();
  });

  group('LoadExpensesEvent', () {
    final expenses = [
      ExpenseModel(
        id: '1',
        category: 'Food',
        amount: 10.0,
        date: DateTime(2025),
      ),
      ExpenseModel(
        id: '2',
        category: 'Transport',
        amount: 5.5,
        date: DateTime(2025, 1, 2),
      ),
    ];

    late MockExpenseRepository repo1;
    blocTest<ExpenseBloc, ExpenseState>(
      'emits [loading, success] with list',
      build: () {
        repo1 = MockExpenseRepository();
        when(
          () => repo1.getAllExpenses(),
        ).thenAnswer((_) async => Right(expenses));
        return ExpenseBloc(
          addExpense: AddExpenseUseCase(repo1),
          getAllExpenses: GetAllExpensesUseCase(repo1),
          deleteExpense: DeleteExpenseUseCase(repo1),
        );
      },
      act: (b) => b.add(LoadExpensesEvent()),
      expect: () => [
        isA<ExpenseState>().having(
          (s) => s.status,
          'status',
          BlocStatus.loading,
        ),
        isA<ExpenseState>()
            .having((s) => s.status, 'status', BlocStatus.success)
            .having((s) => s.expenses.length, 'len', 2),
      ],
      verify: (_) {
        verify(() => repo1.getAllExpenses()).called(1);
      },
    );

    late MockExpenseRepository repo2;
    blocTest<ExpenseBloc, ExpenseState>(
      'emits [loading, failure] on error',
      build: () {
        repo2 = MockExpenseRepository();
        when(
          () => repo2.getAllExpenses(),
        ).thenAnswer((_) async => const Left(AppUnexpectedException()));
        return ExpenseBloc(
          addExpense: AddExpenseUseCase(repo2),
          getAllExpenses: GetAllExpensesUseCase(repo2),
          deleteExpense: DeleteExpenseUseCase(repo2),
        );
      },
      act: (b) => b.add(LoadExpensesEvent()),
      expect: () => [
        isA<ExpenseState>().having(
          (s) => s.status,
          'status',
          BlocStatus.loading,
        ),
        isA<ExpenseState>().having(
          (s) => s.status,
          'status',
          BlocStatus.failure,
        ),
      ],
    );
  });

  group('AddExpenseEvent', () {
    final expense = ExpenseModel(
      id: '3',
      category: 'Coffee',
      amount: 3.0,
      date: DateTime(2025, 1, 3),
    );

    late MockExpenseRepository repo3;
    blocTest<ExpenseBloc, ExpenseState>(
      'emits [loading, success] and appends on true',
      build: () {
        repo3 = MockExpenseRepository();
        when(
          () => repo3.addExpense(expense),
        ).thenAnswer((_) async => const Right(true));
        return ExpenseBloc(
          addExpense: AddExpenseUseCase(repo3),
          getAllExpenses: GetAllExpensesUseCase(repo3),
          deleteExpense: DeleteExpenseUseCase(repo3),
        );
      },
      act: (b) => b.add(AddExpenseEvent(expense)),
      expect: () => [
        isA<ExpenseState>().having(
          (s) => s.status,
          'status',
          BlocStatus.loading,
        ),
        isA<ExpenseState>()
            .having((s) => s.status, 'status', BlocStatus.success)
            .having((s) => s.expenses, 'expenses', contains(expense)),
      ],
      verify: (_) {
        verify(() => repo3.addExpense(expense)).called(1);
      },
    );

    late MockExpenseRepository repo4;
    blocTest<ExpenseBloc, ExpenseState>(
      'emits [loading, failure] on error',
      build: () {
        repo4 = MockExpenseRepository();
        when(
          () => repo4.addExpense(expense),
        ).thenAnswer((_) async => const Left(AppUnexpectedException()));
        return ExpenseBloc(
          addExpense: AddExpenseUseCase(repo4),
          getAllExpenses: GetAllExpensesUseCase(repo4),
          deleteExpense: DeleteExpenseUseCase(repo4),
        );
      },
      act: (b) => b.add(AddExpenseEvent(expense)),
      expect: () => [
        isA<ExpenseState>().having(
          (s) => s.status,
          'status',
          BlocStatus.loading,
        ),
        isA<ExpenseState>().having(
          (s) => s.status,
          'status',
          BlocStatus.failure,
        ),
      ],
    );
  });

  group('DeleteExpenseEvent', () {
    const id = '1';

    late MockExpenseRepository repo5;
    blocTest<ExpenseBloc, ExpenseState>(
      'emits [loading, success] and removes when true',
      build: () {
        repo5 = MockExpenseRepository();
        when(() => repo5.getAllExpenses()).thenAnswer(
          (_) async => Right([
            ExpenseModel(
              id: id,
              category: 'Food',
              amount: 10.0,
              date: DateTime(2025),
            ),
          ]),
        );
        when(
          () => repo5.deleteExpense(id),
        ).thenAnswer((_) async => const Right(true));
        return ExpenseBloc(
          addExpense: AddExpenseUseCase(repo5),
          getAllExpenses: GetAllExpensesUseCase(repo5),
          deleteExpense: DeleteExpenseUseCase(repo5),
        );
      },
      seed: () => const ExpenseState(),
      act: (b) async {
        b.add(LoadExpensesEvent());
        await Future<void>.delayed(const Duration(milliseconds: 1));
        b.add(DeleteExpenseEvent(id));
      },
      expect: () => [
        isA<ExpenseState>().having(
          (s) => s.status,
          'status',
          BlocStatus.loading,
        ),
        isA<ExpenseState>().having(
          (s) => s.status,
          'status',
          BlocStatus.success,
        ),
        isA<ExpenseState>().having(
          (s) => s.status,
          'status',
          BlocStatus.loading,
        ),
        isA<ExpenseState>()
            .having((s) => s.status, 'status', BlocStatus.success)
            .having((s) => s.expenses, 'expenses', isEmpty),
      ],
      verify: (_) {
        verify(() => repo5.deleteExpense(id)).called(1);
      },
    );

    late MockExpenseRepository repo6;
    blocTest<ExpenseBloc, ExpenseState>(
      'emits [loading, failure] on error',
      build: () {
        repo6 = MockExpenseRepository();
        when(
          () => repo6.deleteExpense(id),
        ).thenAnswer((_) async => const Left(AppUnexpectedException()));
        return ExpenseBloc(
          addExpense: AddExpenseUseCase(repo6),
          getAllExpenses: GetAllExpensesUseCase(repo6),
          deleteExpense: DeleteExpenseUseCase(repo6),
        );
      },
      act: (b) => b.add(DeleteExpenseEvent(id)),
      expect: () => [
        isA<ExpenseState>().having(
          (s) => s.status,
          'status',
          BlocStatus.loading,
        ),
        isA<ExpenseState>().having(
          (s) => s.status,
          'status',
          BlocStatus.failure,
        ),
      ],
    );
  });
}
