import 'package:expense_tracker_lite/data/models/expense_model.dart';
import 'package:expense_tracker_lite/presentation/pages/add_expense/bloc/expense/expense_bloc.dart';
import 'package:expense_tracker_lite/presentation/pages/home/widgets/balance_card.dart';
import 'package:expense_tracker_lite/presentation/pages/home/widgets/expenses_list.dart';
import 'package:expense_tracker_lite/presentation/pages/home/widgets/pagination_controls.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class HomePage extends HookWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // pagination state
    final page = useState<int>(0);
    const pageSize = 4;

    // Trigger load when page is first built
    useEffect(() {
      // ask bloc to load expenses
      final bloc = context.read<ExpenseBloc>();
      bloc.add(LoadExpensesEvent());
      return null;
    }, const []);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: BalanceCard(),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Recent Expenses',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: BlocBuilder<ExpenseBloc, ExpenseState>(
                        builder: (context, state) {
                          final List<ExpenseModel> items;
                          if (state.isSuccess) {
                            items = state.expenses;
                          } else if (state.isLoading) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          } else if (state.isFailure) {
                            return Center(child: Text('Error: ${state.error}'));
                          } else {
                            items = [];
                          }

                          final totalPages = (items.length / pageSize).ceil();
                          final start = page.value * pageSize;
                          final end = (start + pageSize).clamp(0, items.length);
                          final pageItems = items.isEmpty
                              ? <ExpenseModel>[]
                              : items.sublist(start, end);

                          return Column(
                            children: [
                              Expanded(child: ExpensesList(items: pageItems)),
                              PaginationControls(
                                currentPage: page.value,
                                totalPages: totalPages,
                                onNext: () {
                                  if (page.value < totalPages - 1) {
                                    page.value += 1;
                                  }
                                },
                                onPrev: () {
                                  if (page.value > 0) page.value -= 1;
                                },
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
