import 'package:equatable/equatable.dart';
import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/presentation/index.dart';

base class BaseState extends Equatable {
  const BaseState({
    this.status = BlocStatus.initial,
    this.error,
    this.successMessage,
  });

  final BlocStatus status;
  final AppException? error;
  final String? successMessage;

  /// Shorthand for `status == BlocStatus.loading`
  bool get isLoading => status == BlocStatus.loading;

  /// Shorthand for `status == BlocStatus.success`
  bool get isSuccess => status == BlocStatus.success;

  /// Shorthand for `status == BlocStatus.failure`

  bool get isFailure => status == BlocStatus.failure;

  @override
  List<Object?> get props => [status, error, successMessage];
}
