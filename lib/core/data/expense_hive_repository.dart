import 'package:expense_tracker_lite/data/models/expense_model.dart';
import 'package:hive/hive.dart';

class ExpenseHiveRepository {
  static const String boxName = 'expenses';

  Future<void> addExpense(ExpenseModel expense) async {
    final box = await Hive.openBox<ExpenseModel>(boxName);
    await box.put(expense.id, expense);
    await box.close();
  }

  Future<List<ExpenseModel>> getAllExpenses() async {
    final box = await Hive.openBox<ExpenseModel>(boxName);
    final values = box.values.toList();
    await box.close();
    return values;
  }

  Future<void> deleteExpense(String id) async {
    final box = await Hive.openBox<ExpenseModel>(boxName);
    await box.delete(id);
    await box.close();
  }
}
