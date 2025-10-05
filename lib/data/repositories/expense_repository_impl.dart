import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/data/index.dart';
import 'package:expense_tracker_lite/domain/index.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ExpenseRepository)
class ExpenseRepositoryImpl implements ExpenseRepository {
  final ExpenseLocalDataSource localDataSource;

  ExpenseRepositoryImpl({required this.localDataSource});

  @override
  FutureResult<bool> addExpense(ExpenseModel expense) async {
    try {
      final result = await localDataSource.addExpense(expense);
      return Right(result);
    } catch (e) {
      return Left(AppException.fromException(e));
    }
  }

  @override
  FutureResult<bool> deleteExpense(String id) async {
    try {
      final result = await localDataSource.deleteExpense(id);
      return Right(result);
    } catch (e) {
      return Left(AppException.fromException(e));
    }
  }

  @override
  FutureResult<List<ExpenseModel>> getAllExpenses() async {
    try {
      final result = await localDataSource.getAllExpenses();
      return Right(result);
    } catch (e) {
      return Left(AppException.fromException(e));
    }
  }
}
