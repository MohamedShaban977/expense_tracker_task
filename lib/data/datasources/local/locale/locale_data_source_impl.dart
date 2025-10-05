import 'package:expense_tracker_lite/data/index.dart';
import 'package:expense_tracker_lite/domain/index.dart';

import 'package:injectable/injectable.dart';

@Injectable(as: LocaleDataSource)
final class LocaleDataSourceImpl implements LocaleDataSource {
  const LocaleDataSourceImpl({
    @Named.from(SharedPreferencesRepoImpl) required this.storageRepo,
  });

  final StorageRepo storageRepo;

  @override
  Future<void> changeLocale({required String locale}) async {
    await storageRepo.write(key: StorageKeys.locale, value: locale);
  }

  @override
  Future<String?> getLocale() async =>
      await storageRepo.read(StorageKeys.locale);
}
