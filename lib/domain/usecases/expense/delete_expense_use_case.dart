import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/domain/index.dart';
import 'package:injectable/injectable.dart';

@injectable
class DeleteExpenseUseCase implements UseCase<bool, String> {
  final ExpenseRepository repository;

  DeleteExpenseUseCase(this.repository);

  @override
  FutureResult<bool> call(String id) {
    return repository.deleteExpense(id);
  }
}
