import 'package:expense_tracker_lite/data/models/expense_model.dart';
import 'package:expense_tracker_lite/presentation/pages/home/widgets/expense_card.dart';
import 'package:flutter/material.dart';

class ExpensesList extends StatelessWidget {
  final List<ExpenseModel> items;
  const ExpensesList({required this.items, super.key});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Center(child: Text('No expenses yet'));
    }

    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) => ExpenseCard(expense: items[index]),
    );
  }
}
