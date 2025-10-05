import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stream_transform/stream_transform.dart';

final class BaseEventTransformer {
  static EventTransformer<Event> debounce<Event>({
    int debounceDuration = 800,
  }) =>
      (events, mapper) => events
          .debounce(Duration(milliseconds: debounceDuration))
          .switchMap(mapper);
}
