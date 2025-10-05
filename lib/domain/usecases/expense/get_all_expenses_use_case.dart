import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/data/models/expense_model.dart';
import 'package:expense_tracker_lite/domain/index.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllExpensesUseCase implements UseCase<List<ExpenseModel>, NoParams> {
  final ExpenseRepository repository;

  GetAllExpensesUseCase(this.repository);

  @override
  FutureResult<List<ExpenseModel>> call(NoParams params) {
    return repository.getAllExpenses();
  }
}
