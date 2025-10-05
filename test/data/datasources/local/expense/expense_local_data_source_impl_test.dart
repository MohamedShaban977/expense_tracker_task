import 'dart:io';

import 'package:expense_tracker_lite/data/datasources/local/expense/expense_data_source_impl.dart';
import 'package:expense_tracker_lite/data/models/expense_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

void main() {
  late Directory tempDir;
  late ExpenseLocalDataSourceImpl dataSource;

  setUpAll(() async {
    // Create a temporary directory for Hive
    tempDir = await Directory.systemTemp.createTemp('hive_test');
    Hive.init(tempDir.path);
    Hive.registerAdapter(ExpenseAdapter());
  });

  tearDownAll(() async {
    await Hive.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  setUp(() {
    dataSource = const ExpenseLocalDataSourceImpl();
  });

  test('addExpense stores item and getAllExpenses returns it', () async {
    final expense = ExpenseModel(
      id: 'e1',
      category: 'Food',
      amount: 12.5,
      date: DateTime(2025, 10, 5),
      note: 'Burger',
    );

    final added = await dataSource.addExpense(expense);
    expect(added, isTrue);

    final all = await dataSource.getAllExpenses();
    expect(all.length, 1);
    expect(all.first.id, 'e1');
    expect(all.first.category, 'Food');
  });

  test('deleteExpense removes item', () async {
    final expense = ExpenseModel(
      id: 'e2',
      category: 'Coffee',
      amount: 4.0,
      date: DateTime(2025, 10, 5),
    );

    await dataSource.addExpense(expense);
    final before = await dataSource.getAllExpenses();
    expect(before.where((e) => e.id == 'e2').length, 1);

    final deleted = await dataSource.deleteExpense('e2');
    expect(deleted, isTrue);

    final after = await dataSource.getAllExpenses();
    expect(after.where((e) => e.id == 'e2').isEmpty, isTrue);
  });
}
