import 'package:equatable/equatable.dart';
import 'package:expense_tracker_lite/core/utils/result_type.dart';

abstract interface class UseCase<Type, Params> {
  FutureResult<Type> call(Params params);
}

class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => [];
}
