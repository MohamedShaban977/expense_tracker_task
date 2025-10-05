import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/error/app_exception.dart';

typedef Result<T> = Either<AppException, T>;
typedef FutureResult<T> = Future<Either<AppException, T>>;
