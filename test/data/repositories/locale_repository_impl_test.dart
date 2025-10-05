import 'package:dartz/dartz.dart';
import 'package:expense_tracker_lite/core/error/app_exception.dart';
import 'package:expense_tracker_lite/data/datasources/local/locale/locale_data_source.dart';
import 'package:expense_tracker_lite/data/repositories/locale_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockLocaleDataSource extends Mock implements LocaleDataSource {}

void main() {
  late MockLocaleDataSource mockDataSource;
  late LocaleRepositoryImpl repository;

  setUp(() {
    mockDataSource = MockLocaleDataSource();
    repository = LocaleRepositoryImpl(localeDataSource: mockDataSource);
  });

  group('changeLocale', () {
    test('returns Right(null) on success and calls dataSource', () async {
      when(
        () => mockDataSource.changeLocale(locale: 'en'),
      ).thenAnswer((_) async {});

      final result = await repository.changeLocale(
        locale: 'en',
        updateRemote: false,
      );
      expect(result, const Right(null));
      verify(() => mockDataSource.changeLocale(locale: 'en')).called(1);
    });

    test('returns Left(AppCacheException) on exception', () async {
      when(
        () => mockDataSource.changeLocale(locale: 'en'),
      ).thenThrow(Exception('failed'));

      final result = await repository.changeLocale(
        locale: 'en',
        updateRemote: false,
      );
      expect(result.isLeft(), isTrue);
      result.fold(
        (l) => expect(l, isA<AppCacheException>()),
        (_) => fail('Expected Left'),
      );
    });
  });

  group('getLocale', () {
    test('returns Right(locale) on success', () async {
      when(() => mockDataSource.getLocale()).thenAnswer((_) async => 'ar');

      final result = await repository.getLocale();
      expect(result, const Right('ar'));
      verify(() => mockDataSource.getLocale()).called(1);
    });

    test('returns Left(AppCacheException) on exception', () async {
      when(() => mockDataSource.getLocale()).thenThrow(Exception('err'));

      final result = await repository.getLocale();
      expect(result.isLeft(), isTrue);
      result.fold(
        (l) => expect(l, isA<AppCacheException>()),
        (_) => fail('Expected Left'),
      );
    });
  });
}
