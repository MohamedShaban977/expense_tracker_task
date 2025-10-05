import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/error/app_exception.dart';
import 'package:expense_tracker_lite/data/datasources/local/expense/expense_data_source.dart';
import 'package:expense_tracker_lite/data/models/expense_model.dart';
import 'package:expense_tracker_lite/data/repositories/expense_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockExpenseLocalDataSource extends Mock
    implements ExpenseLocalDataSource {}

void main() {
  late MockExpenseLocalDataSource mockLocal;
  late ExpenseRepositoryImpl repository;

  setUp(() {
    mockLocal = MockExpenseLocalDataSource();
    repository = ExpenseRepositoryImpl(localDataSource: mockLocal);
  });

  group('addExpense', () {
    final expense = ExpenseModel(
      id: 'x1',
      category: 'Groceries',
      amount: 50.0,
      date: DateTime(2025, 10, 5),
    );

    test('returns Right(true) on success', () async {
      when(() => mockLocal.addExpense(expense)).thenAnswer((_) async => true);
      final result = await repository.addExpense(expense);
      expect(result, const Right(true));
      verify(() => mockLocal.addExpense(expense)).called(1);
    });

    test('returns Left(AppException) on exception', () async {
      when(() => mockLocal.addExpense(expense)).thenThrow(Exception('fail'));
      final result = await repository.addExpense(expense);
      expect(result.isLeft(), isTrue);
    });
  });

  group('deleteExpense', () {
    test('returns Right(true) on success', () async {
      when(() => mockLocal.deleteExpense('x1')).thenAnswer((_) async => true);
      final result = await repository.deleteExpense('x1');
      expect(result, const Right(true));
      verify(() => mockLocal.deleteExpense('x1')).called(1);
    });

    test('returns Left(AppException) on exception', () async {
      when(() => mockLocal.deleteExpense('x1')).thenThrow(Exception('boom'));
      final result = await repository.deleteExpense('x1');
      expect(result.isLeft(), isTrue);
    });
  });

  group('getAllExpenses', () {
    test('returns Right(list) on success', () async {
      final list = [
        ExpenseModel(
          id: 'a',
          category: 'Food',
          amount: 10.0,
          date: DateTime(2025),
        ),
      ];
      when(() => mockLocal.getAllExpenses()).thenAnswer((_) async => list);
      final result = await repository.getAllExpenses();
      expect(result, Right(list));
      verify(() => mockLocal.getAllExpenses()).called(1);
    });

    test('returns Left(AppException) on exception', () async {
      when(() => mockLocal.getAllExpenses()).thenThrow(Exception('err'));
      final result = await repository.getAllExpenses();
      expect(result.isLeft(), isTrue);
      result.fold(
        (l) => expect(l, isA<AppException>()),
        (_) => fail('Expected Left'),
      );
    });
  });
}
