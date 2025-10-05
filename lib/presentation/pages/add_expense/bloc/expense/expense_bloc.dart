import 'package:bloc/bloc.dart';
import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/data/models/expense_model.dart';
import 'package:expense_tracker_lite/domain/index.dart';
import 'package:expense_tracker_lite/presentation/index.dart';
import 'package:injectable/injectable.dart';

part 'expense_event.dart';
part 'expense_state.dart';

@injectable
class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final AddExpenseUseCase addExpense;
  final GetAllExpensesUseCase getAllExpenses;
  final DeleteExpenseUseCase deleteExpense;

  ExpenseBloc({
    required this.addExpense,
    required this.getAllExpenses,
    required this.deleteExpense,
  }) : super(const ExpenseState()) {
    on<LoadExpensesEvent>(_onLoad);
    on<AddExpenseEvent>(_onAdd);
    on<DeleteExpenseEvent>(_onDelete);
  }

  Future<void> _onLoad(
    LoadExpensesEvent event,
    Emitter<ExpenseState> emit,
  ) async {
    emit(state.copyWith(status: BlocStatus.loading));

    final result = await getAllExpenses.call(const NoParams());
    result.fold(
      (failure) =>
          emit(state.copyWith(status: BlocStatus.failure, error: failure)),
      (list) =>
          emit(state.copyWith(status: BlocStatus.success, expenses: list)),
    );
  }

  Future<void> _onAdd(AddExpenseEvent event, Emitter<ExpenseState> emit) async {
    emit(state.copyWith(status: BlocStatus.loading));

    final result = await addExpense.call(event.expense);

    result.fold(
      (failure) =>
          emit(state.copyWith(status: BlocStatus.failure, error: failure)),
      (isAdded) => emit(
        state.copyWith(
          status: BlocStatus.success,
          expenses: isAdded
              ? [...state.expenses, event.expense]
              : state.expenses,
        ),
      ),
    );
  }

  Future<void> _onDelete(
    DeleteExpenseEvent event,
    Emitter<ExpenseState> emit,
  ) async {
    emit(state.copyWith(status: BlocStatus.loading));
    final result = await deleteExpense.call(event.id);
    result.fold(
      (failure) =>
          emit(state.copyWith(status: BlocStatus.failure, error: failure)),
      (isDeleted) => emit(
        state.copyWith(
          status: BlocStatus.success,
          expenses: isDeleted
              ? state.expenses
                    .where((element) => element.id != event.id)
                    .toList()
              : state.expenses,
        ),
      ),
    );
  }
}
