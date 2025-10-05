import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/enums/supported_locales.dart';
import 'package:expense_tracker_lite/core/error/app_exception.dart';
import 'package:expense_tracker_lite/core/locale/locale_constants.dart';
import 'package:expense_tracker_lite/core/utils/current_locale_state.dart';
import 'package:expense_tracker_lite/domain/base/usecase.dart';
import 'package:expense_tracker_lite/domain/usecases/locale/change_locale_use_case.dart';
import 'package:expense_tracker_lite/domain/usecases/locale/get_locale_use_case.dart';
import 'package:expense_tracker_lite/presentation/base/bloc_status.dart';
import 'package:expense_tracker_lite/presentation/pages/app_view/bloc/locale/locale_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockChangeLocaleUseCase extends Mock implements ChangeLocaleUseCase {}

class MockGetLocaleUseCase extends Mock implements GetLocaleUseCase {}

void main() {
  late MockChangeLocaleUseCase mockChangeLocale;
  late MockGetLocaleUseCase mockGetLocale;

  setUpAll(() {
    registerFallbackValue(LocaleParams(locale: 'en', updateRemote: false));
  });

  setUp(() {
    mockChangeLocale = MockChangeLocaleUseCase();
    mockGetLocale = MockGetLocaleUseCase();
  });

  LocaleBloc buildBloc() => LocaleBloc(
    changeLocaleUseCase: mockChangeLocale,
    getLocaleUseCase: mockGetLocale,
  );

  group('LocaleChangedEvent', () {
    blocTest<LocaleBloc, LocaleState>(
      'emits success and updates CurrentLocaleState',
      setUp: () {
        when(
          () => mockChangeLocale.call(any()),
        ).thenAnswer((_) async => const Right(null));
      },
      build: buildBloc,
      act: (bloc) =>
          bloc.add(LocaleChangedEvent(locale: 'en', isAuthenticated: false)),
      expect: () => const [
        LocaleState(locale: 'en', status: BlocStatus.success),
      ],
      verify: (_) {
        expect(CurrentLocaleState.instance.locale, SupportedLocales.en);
        verify(
          () => mockChangeLocale.call(any(that: isA<LocaleParams>())),
        ).called(1);
      },
    );
  });

  group('LocaleCachedRequestedEvent', () {
    blocTest<LocaleBloc, LocaleState>(
      'emits success with stored locale when Right(locale)',
      setUp: () {
        when(
          () => mockGetLocale.call(const NoParams()),
        ).thenAnswer((_) async => const Right('ar'));
      },
      build: buildBloc,
      act: (bloc) => bloc.add(LocaleCachedRequestedEvent()),
      expect: () => const [
        LocaleState(locale: 'ar', status: BlocStatus.success),
      ],
      verify: (_) {
        expect(CurrentLocaleState.instance.locale, SupportedLocales.ar);
      },
    );

    blocTest<LocaleBloc, LocaleState>(
      'emits success with default when Right(null)',
      setUp: () {
        when(
          () => mockGetLocale.call(const NoParams()),
        ).thenAnswer((_) async => const Right(null));
      },
      build: buildBloc,
      act: (bloc) => bloc.add(LocaleCachedRequestedEvent()),
      expect: () => [
        LocaleState(
          locale: kDefaultLanguage.languageCode,
          status: BlocStatus.success,
        ),
      ],
      verify: (_) {
        expect(CurrentLocaleState.instance.locale, kDefaultLanguage);
      },
    );

    blocTest<LocaleBloc, LocaleState>(
      'emits nothing on Left(error)',
      setUp: () {
        when(
          () => mockGetLocale.call(const NoParams()),
        ).thenAnswer((_) async => const Left(AppUnexpectedException()));
      },
      build: buildBloc,
      act: (bloc) => bloc.add(LocaleCachedRequestedEvent()),
      expect: () => <LocaleState>[],
    );
  });
}
