import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:expense_tracker_lite/core/index.dart';
import 'package:injectable/injectable.dart';

part 'timer_event.dart';
part 'timer_state.dart';

@injectable
class TimerBloc extends Bloc<TimerEvent, TimerState> {
  TimerBloc() : super(const TimerInitial()) {
    on<TimerStarted>(_onTimerStarted);
    on<TimerStopped>(_onTimerStopped);
    on<TimerUpdated>(_onTimerUpdated);
  }

  Timer? _timer;

  void _onTimerStarted(TimerStarted event, Emitter<TimerState> emit) {
    _stopTimer();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timer.tick >= event.lengthInSeconds) {
        safeAdd(const TimerStopped());
      } else {
        safeAdd(TimerUpdated(value: event.lengthInSeconds - timer.tick));
      }
    });
    emit(TimerState(value: event.lengthInSeconds));
  }

  void _stopTimer() {
    if (_timer != null) {
      _timer!.cancel();
    }
  }

  void _onTimerStopped(TimerStopped event, Emitter<TimerState> emit) {
    _stopTimer();
    emit(const TimerInitial());
  }

  void _onTimerUpdated(TimerUpdated event, Emitter<TimerState> emit) {
    emit(TimerState(value: event.value));
  }

  @override
  Future<void> close() {
    _timer?.cancel();

    return super.close();
  }
}
