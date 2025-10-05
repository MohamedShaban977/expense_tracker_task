import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/error/app_exception.dart';
import 'package:expense_tracker_lite/data/models/expense_model.dart';
import 'package:expense_tracker_lite/domain/base/usecase.dart';
import 'package:expense_tracker_lite/domain/repositories/expense_repository.dart';
import 'package:expense_tracker_lite/domain/usecases/expense/get_all_expenses_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockExpenseRepository extends Mock implements ExpenseRepository {}

void main() {
  late MockExpenseRepository mockRepository;
  late GetAllExpensesUseCase useCase;

  setUp(() {
    mockRepository = MockExpenseRepository();
    useCase = GetAllExpensesUseCase(mockRepository);
  });

  final tExpenses = <ExpenseModel>[];

  test('should return list of expenses when repository returns data', () async {
    when(
      () => mockRepository.getAllExpenses(),
    ).thenAnswer((_) async => Right(tExpenses));

    final result = await useCase.call(const NoParams());

    expect(result, Right(tExpenses));
    verify(() => mockRepository.getAllExpenses()).called(1);
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return AppException when repository throws', () async {
    const exception = AppUnexpectedException();
    when(
      () => mockRepository.getAllExpenses(),
    ).thenAnswer((_) async => const Left(exception));

    final result = await useCase.call(const NoParams());

    expect(result, const Left(exception));
    verify(() => mockRepository.getAllExpenses()).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
