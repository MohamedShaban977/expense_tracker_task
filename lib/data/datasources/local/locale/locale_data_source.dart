abstract interface class LocaleDataSource {
  Future<String?> getLocale();

  Future<void> changeLocale({required String locale});
}
