import 'package:expense_tracker_lite/data/index.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExpenseLocalDataSource)
class ExpenseLocalDataSourceImpl implements ExpenseLocalDataSource {
  static const String boxName = 'expenses';

  const ExpenseLocalDataSourceImpl();

  Future<Box<ExpenseModel>> _openBox() async {
    return await Hive.openBox<ExpenseModel>(boxName);
  }

  @override
  Future<bool> addExpense(ExpenseModel expense) async {
    final box = await _openBox();
    await box.put(expense.id, expense);
    await box.close();
    return true;
  }

  @override
  Future<bool> deleteExpense(String id) async {
    final box = await _openBox();
    await box.delete(id);
    await box.close();
    return true;
  }

  @override
  Future<List<ExpenseModel>> getAllExpenses() async {
    final box = await _openBox();
    final values = box.values.toList();
    await box.close();
    return values;
  }
}
