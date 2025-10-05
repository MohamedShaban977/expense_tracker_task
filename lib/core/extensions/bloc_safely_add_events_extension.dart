import 'package:bloc/bloc.dart';

/// This extension is used to safely add events from bloc event handlers
/// and avoid the exception "Cannot add new events after calling close"
/// so [safeAdd] is meant to be used inside bloc event handlers
extension BlocSafelyAddEventsExtension on Bloc {
  void safeAdd<Event>(Event event) {
    if (!isClosed) {
      add(event);
    }
  }
}
