part of 'expense_bloc.dart';

final class ExpenseState extends BaseState {
  const ExpenseState({
    super.status = BlocStatus.initial,
    super.error,
    this.expenses = const [],
  });

  final List<ExpenseModel> expenses;

  ExpenseState copyWith({
    BlocStatus? status,
    AppException? error,
    List<ExpenseModel>? expenses,
  }) {
    return ExpenseState(
      status: status ?? this.status,
      error: error ?? this.error,
      expenses: expenses ?? this.expenses,
    );
  }

  @override
  List<Object?> get props => [error, status, expenses];
}
