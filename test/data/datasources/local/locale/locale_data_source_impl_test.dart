import 'package:expense_tracker_lite/data/datasources/local/locale/locale_data_source_impl.dart';
import 'package:expense_tracker_lite/data/storage/storage_keys.dart';
import 'package:expense_tracker_lite/domain/repositories/storage_repo.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockStorageRepo extends Mock implements StorageRepo {}

void main() {
  late MockStorageRepo mockStorage;
  late LocaleDataSourceImpl dataSource;

  setUp(() {
    mockStorage = MockStorageRepo();
    dataSource = LocaleDataSourceImpl(storageRepo: mockStorage);
  });

  test('changeLocale writes to storage with correct key and value', () async {
    when(
      () => mockStorage.write(
        key: any(named: 'key'),
        value: any(named: 'value'),
      ),
    ).thenAnswer((_) async {});

    await dataSource.changeLocale(locale: 'en');

    verify(
      () => mockStorage.write(key: StorageKeys.locale, value: 'en'),
    ).called(1);
  });

  test(
    'getLocale reads from storage with correct key and returns value',
    () async {
      when(
        () => mockStorage.read(StorageKeys.locale),
      ).thenAnswer((_) async => 'ar');

      final result = await dataSource.getLocale();

      expect(result, 'ar');
      verify(() => mockStorage.read(StorageKeys.locale)).called(1);
    },
  );
}
