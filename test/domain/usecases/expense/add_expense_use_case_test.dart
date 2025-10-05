import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/error/app_exception.dart';
import 'package:expense_tracker_lite/data/models/expense_model.dart';
import 'package:expense_tracker_lite/domain/repositories/expense_repository.dart';
import 'package:expense_tracker_lite/domain/usecases/expense/add_expense_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockExpenseRepository extends Mock implements ExpenseRepository {}

void main() {
  late MockExpenseRepository mockRepository;
  late AddExpenseUseCase useCase;

  setUpAll(() {
    registerFallbackValue(
      ExpenseModel(
        id: 'id',
        category: 'food',
        amount: 10.0,
        date: DateTime(2024),
      ),
    );
  });

  setUp(() {
    mockRepository = MockExpenseRepository();
    useCase = AddExpenseUseCase(mockRepository);
  });

  final tExpense = ExpenseModel(
    id: '1',
    category: 'groceries',
    amount: 42.5,
    date: DateTime(2025, 10, 5),
    note: 'weekly shopping',
  );

  test('returns true when repository adds expense successfully', () async {
    when(
      () => mockRepository.addExpense(any()),
    ).thenAnswer((_) async => const Right(true));

    final result = await useCase.call(tExpense);

    expect(result, const Right(true));
    verify(() => mockRepository.addExpense(tExpense)).called(1);
    verifyNoMoreInteractions(mockRepository);
  });

  test('returns AppException when repository returns failure', () async {
    const exception = AppUnexpectedException();
    when(
      () => mockRepository.addExpense(any()),
    ).thenAnswer((_) async => const Left(exception));

    final result = await useCase.call(tExpense);

    expect(result, const Left(exception));
    verify(() => mockRepository.addExpense(tExpense)).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
