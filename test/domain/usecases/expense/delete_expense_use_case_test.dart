import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/error/app_exception.dart';
import 'package:expense_tracker_lite/domain/repositories/expense_repository.dart';
import 'package:expense_tracker_lite/domain/usecases/expense/delete_expense_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockExpenseRepository extends Mock implements ExpenseRepository {}

void main() {
  late MockExpenseRepository mockRepository;
  late DeleteExpenseUseCase useCase;

  setUp(() {
    mockRepository = MockExpenseRepository();
    useCase = DeleteExpenseUseCase(mockRepository);
  });

  const tId = 'exp-123';

  test('returns true when repository deletes expense successfully', () async {
    when(
      () => mockRepository.deleteExpense(tId),
    ).thenAnswer((_) async => const Right(true));

    final result = await useCase.call(tId);

    expect(result, const Right(true));
    verify(() => mockRepository.deleteExpense(tId)).called(1);
    verifyNoMoreInteractions(mockRepository);
  });

  test('returns AppException when repository returns failure', () async {
    const exception = AppUnexpectedException();
    when(
      () => mockRepository.deleteExpense(tId),
    ).thenAnswer((_) async => const Left(exception));

    final result = await useCase.call(tId);

    expect(result, const Left(exception));
    verify(() => mockRepository.deleteExpense(tId)).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
