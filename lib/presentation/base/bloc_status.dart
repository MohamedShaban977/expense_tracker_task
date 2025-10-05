enum BlocStatus {
  initial,
  success,
  empty,
  failure,
  loading,
  loadingMore;

  @override
  String toString() => name;
}
