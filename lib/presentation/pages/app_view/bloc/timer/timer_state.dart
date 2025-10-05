part of 'timer_bloc.dart';

class TimerState extends Equatable {
  const TimerState({required this.value});
  final num value;
  bool get isRunning => value > 0;

  @override
  List<Object?> get props => [value];
}

class TimerInitial extends TimerState {
  const TimerInitial() : super(value: 0);
  @override
  List<Object> get props => [];
}
