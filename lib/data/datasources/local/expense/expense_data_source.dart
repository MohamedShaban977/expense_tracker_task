import 'package:expense_tracker_lite/data/index.dart';

abstract interface class ExpenseLocalDataSource {
  Future<bool> addExpense(ExpenseModel expense);
  Future<List<ExpenseModel>> getAllExpenses();
  Future<bool> deleteExpense(String id);
}
