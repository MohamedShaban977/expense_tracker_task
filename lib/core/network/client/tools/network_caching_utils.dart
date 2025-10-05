import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:dio_cache_interceptor_hive_store/dio_cache_interceptor_hive_store.dart';
import 'package:expense_tracker_lite/core/network/utils/index.dart';
import 'package:path_provider/path_provider.dart' as pp;

/// **Handles caching mechanism for the network layer**
final class NetworkCachingUtils {
  CacheOptions? cacheOptions;
  CacheStore? _cacheStore;

  /// Initializes the caching options and store for the network layer caching mechanism.
  /// **Must be called before any network requests**
  Future<void> init() async {
    final dir = await pp.getApplicationDocumentsDirectory();
    _cacheStore = HiveCacheStore(dir.path);
    cacheOptions = CacheOptions(
      store: _cacheStore,
      policy: CachePolicy.refreshForceCache,
      hitCacheOnErrorExcept: [401],
      allowPostMethod: true,
    );
  }

  /// Attaches the caching interceptors to the [dio] instance.
  ///
  /// **Must be called after [init]**
  void attachCachingInterceptors(Dio dio) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (RequestOptions options, handler) async {
          /// - If the request has the [HeaderConst.forceRefresh] header set to false,
          /// and the cache is still valid then the request will be intercepted and
          /// the cache will be returned instead.
          ///
          /// - If the request has the [HeaderConst.forceRefresh] header set to true,
          /// then the request will be sent to the server.
          ///
          /// - If the request has the [maxStale] set to zero,
          /// then the request will be sent to the server.
          final cacheOptions = CacheOptions.fromExtra(options);
          final key = CacheOptions.defaultCacheKeyBuilder(options);
          final cache = await _cacheStore?.get(key);
          final responseDurationInSeconds = cache?.responseDate != null
              ? DateTime.now()
                    .difference(cache!.responseDate.toLocal())
                    .inSeconds
              : -1;
          final cacheDuration = cacheOptions?.maxStale?.inSeconds ?? 0;
          final forceRefresh =
              options.headers[HeaderConst.forceRefresh] as bool?;

          if (forceRefresh == false &&
              cacheOptions != null &&
              cacheDuration > 0 &&
              responseDurationInSeconds < cacheDuration) {
            options.extra.addAll(
              cacheOptions.copyWith(policy: CachePolicy.forceCache).toExtra(),
            );
          } else if (cacheOptions != null) {
            options.extra.addAll(
              cacheOptions
                  .copyWith(policy: CachePolicy.refreshForceCache)
                  .toExtra(),
            );
          }
          options.headers.remove(HeaderConst.forceRefresh);

          return handler.next(options);
        },
      ),
    );

    dio.interceptors.add(DioCacheInterceptor(options: cacheOptions!));
  }
}
