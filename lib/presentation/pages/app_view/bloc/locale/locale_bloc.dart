import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:expense_tracker_lite/core/index.dart';
import 'package:expense_tracker_lite/domain/index.dart';
import 'package:expense_tracker_lite/presentation/index.dart';

import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'locale_event.dart';
part 'locale_state.dart';

@injectable
class LocaleBloc extends Bloc<LocaleEvent, LocaleState> {
  LocaleBloc({
    required this.changeLocaleUseCase,
    required this.getLocaleUseCase,
  }) : super(LocaleState(locale: kDefaultLanguage.languageCode)) {
    on<LocaleChangedEvent>(_onLocaleChanged);
    on<LocaleCachedRequestedEvent>(_onLocaleCachedRequested);
  }

  final ChangeLocaleUseCase changeLocaleUseCase;
  final GetLocaleUseCase getLocaleUseCase;

  void _onLocaleChanged(LocaleChangedEvent event, Emitter<LocaleState> emit) {
    changeLocaleUseCase(
      LocaleParams(locale: event.locale, updateRemote: event.isAuthenticated),
    );
    emit(LocaleState(locale: event.locale, status: BlocStatus.success));

    CurrentLocaleState.instance.locale = SupportedLocales.fromLanguageCode(
      event.locale,
    );
  }

  Future<void> _onLocaleCachedRequested(
    LocaleCachedRequestedEvent event,
    Emitter<LocaleState> emit,
  ) async {
    final either = await getLocaleUseCase(const NoParams());
    either.fold((failure) => null, (locale) {
      emit(
        LocaleState(
          locale: locale ?? kDefaultLanguage.languageCode,
          status: BlocStatus.success,
        ),
      );

      CurrentLocaleState.instance.locale = SupportedLocales.fromLanguageCode(
        locale ?? kDefaultLanguage.languageCode,
      );
    });
  }
}
