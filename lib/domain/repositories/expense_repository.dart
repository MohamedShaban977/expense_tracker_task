import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/data/models/expense_model.dart';

abstract class ExpenseRepository {
  FutureResult<bool> addExpense(ExpenseModel expense);
  FutureResult<List<ExpenseModel>> getAllExpenses();
  FutureResult<bool> deleteExpense(String id);
}
