import 'package:expense_tracker_lite/core/data/expense_hive_repository.dart';
import 'package:expense_tracker_lite/data/models/expense_model.dart';
import 'package:expense_tracker_lite/presentation/pages/add_expense/widgets/amount_field.dart';
import 'package:expense_tracker_lite/presentation/pages/add_expense/widgets/category_field.dart';
import 'package:expense_tracker_lite/presentation/pages/add_expense/widgets/date_field.dart';
import 'package:expense_tracker_lite/presentation/pages/add_expense/widgets/note_field.dart';
import 'package:expense_tracker_lite/presentation/pages/add_expense/widgets/receipt_field.dart';
import 'package:expense_tracker_lite/presentation/pages/add_expense/widgets/save_button.dart';
import 'package:expense_tracker_lite/presentation/routes/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:uuid/uuid.dart';

class AddExepensePage extends HookWidget {
  const AddExepensePage({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final amountController = useTextEditingController();
    final noteController = useTextEditingController();
    final category = useState<String>('Entertainment');
    final date = useState<DateTime>(DateTime.now());
    final repo = useMemoized(() => ExpenseHiveRepository());

    Future<void> save() async {
      if (!formKey.currentState!.validate()) return;
      final id = const Uuid().v4();
      final amount =
          double.tryParse(amountController.text.replaceAll(',', '')) ?? 0;
      final expense = ExpenseModel(
        id: id,
        category: category.value,
        amount: amount,
        date: date.value,
        note: noteController.text.isEmpty ? null : noteController.text,
      );

      await repo.addExpense(expense);
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Expense saved')));
      context.nav.toHomePage();
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Add Expense')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CategoryField(
                  value: category.value,
                  onChanged: (v) => category.value = v,
                ),
                const SizedBox(height: 16),
                AmountField(controller: amountController),
                const SizedBox(height: 16),
                DateField(
                  date: date.value,
                  onDateChanged: (d) => date.value = d,
                ),
                const SizedBox(height: 16),
                const ReceiptField(),
                const SizedBox(height: 16),
                NoteField(controller: noteController),
                const SizedBox(height: 24),
                SaveButton(onPressed: save),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
