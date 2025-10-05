import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/data/index.dart';
import 'package:expense_tracker_lite/domain/index.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddExpenseUseCase implements UseCase<bool, ExpenseModel> {
  AddExpenseUseCase(this.repository);

  final ExpenseRepository repository;

  @override
  FutureResult<bool> call(ExpenseModel expense) {
    return repository.addExpense(expense);
  }
}
