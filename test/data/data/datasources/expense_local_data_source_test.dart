import 'dart:io';

import 'package:expense_tracker_lite/data/datasources/local/expense/expense_data_source_impl.dart';
import 'package:expense_tracker_lite/data/models/expense_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

void main() {
  late Directory tempDir;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('hive_test');
    Hive.init(tempDir.path);
    Hive.registerAdapter(ExpenseAdapter());
  });

  tearDownAll(() async {
    await Hive.close();
    try {
      await tempDir.delete(recursive: true);
    } catch (_) {}
  });

  group('ExpenseLocalDataSourceImpl', () {
    const dataSource = ExpenseLocalDataSourceImpl();

    test(
      'addExpense and getAllExpenses should persist and retrieve expense',
      () async {
        final expense = ExpenseModel(
          id: 'test-id',
          category: 'Test',
          amount: 12.34,
          date: DateTime.now(),
        );

        await dataSource.addExpense(expense);
        final all = await dataSource.getAllExpenses();

        expect(all, isNotEmpty);
        expect(all.first.id, equals('test-id'));
        expect(all.first.amount, equals(12.34));
      },
    );

    test('deleteExpense should remove the expense', () async {
      final before = await dataSource.getAllExpenses();
      // ensure at least one exists
      if (before.isEmpty) {
        final e = ExpenseModel(
          id: 'to-delete',
          category: 'x',
          amount: 1,
          date: DateTime.now(),
        );
        await dataSource.addExpense(e);
      }

      final list = await dataSource.getAllExpenses();
      final idToDelete = list.first.id;

      await dataSource.deleteExpense(idToDelete);

      final after = await dataSource.getAllExpenses();
      expect(after.any((e) => e.id == idToDelete), isFalse);
    });
  });
}
