part of 'locale_bloc.dart';

@immutable
sealed class LocaleEvent extends Equatable {}

final class LocaleChangedEvent extends LocaleEvent {
  LocaleChangedEvent({
    required this.locale,
    required this.isAuthenticated,
  });

  final String locale;
  final bool isAuthenticated;

  @override
  List<Object?> get props => [locale];
}

final class LocaleCachedRequestedEvent extends LocaleEvent {
  @override
  List<Object?> get props => [];
}
