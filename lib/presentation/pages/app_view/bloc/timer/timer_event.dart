part of 'timer_bloc.dart';

sealed class TimerEvent extends Equatable {
  const TimerEvent();
}

final class TimerStarted extends TimerEvent {
  const TimerStarted({required this.lengthInSeconds});
  final num lengthInSeconds;

  @override
  List<Object?> get props => [lengthInSeconds];
}

final class TimerStopped extends TimerEvent {
  const TimerStopped();
  @override
  List<Object?> get props => [];
}

final class TimerUpdated extends TimerEvent {
  const TimerUpdated({required this.value});
  final num value;

  @override
  List<Object> get props => [value];
}
