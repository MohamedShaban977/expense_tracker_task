import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:expense_tracker_lite/core/network/client/index.dart';
import 'package:expense_tracker_lite/core/network/client/interceptors/index.dart';
import 'package:expense_tracker_lite/core/network/client/tools/index.dart';
import 'package:expense_tracker_lite/core/network/utils/index.dart';
import 'package:flutter/foundation.dart';

/// **Handles http request & configuring the http client**
///
/// Singleton Class
///
class NetworkManager {
  NetworkManager._internal() {
    _dio = Dio();
    cachingUtils = NetworkCachingUtils();
  }

  static final NetworkManager instance = NetworkManager._internal();
  late Dio _dio;
  GlobalNetworkConfig config = GlobalNetworkConfig();
  late final NetworkCachingUtils cachingUtils;

  /// Configures the network manager using [GlobalNetworkConfig] instance
  ///
  /// which adds global configuration and callbacks to invoke when
  /// the token expires / invalid request detected.
  void configure(GlobalNetworkConfig config) {
    this.config = config;
    _setupDio();
  }

  /// Configures the dio client with the base url and SSL Pinning if enabled in [config] object
  /// and adds interceptors to the client if enabled in [config] object as well.
  Future<void> _setupDio() async {
    _dio.options = BaseOptions(baseUrl: config.baseUrl);
    _dio.options.validateStatus = (status) =>
        status != null && status >= 200 && status < 300;
    _setupSSLPinning();
    await cachingUtils.init();
    _setupInterceptors();
  }

  /// Enables SSL Pinning if [config.enableSSLPinning] is true
  void _setupSSLPinning() {
    if (config.enableSSLPinning) {
      //ignore: deprecated_member_use
      (_dio.httpClientAdapter as IOHttpClientAdapter).onHttpClientCreate =
          (client) {
            client.badCertificateCallback =
                (X509Certificate cert, String host, int port) {
                  if (cert.pem == config.certificatePath) {
                    // Verify the certificate
                    return true;
                  }

                  return false;
                };

            return client;
          };
    }
  }

  set setHttpHeaders(Map<String, String> headers) {
    config.globalHeaders = headers;
  }

  /// Adds interceptors to the dio client
  void _setupInterceptors() {
    _dio.interceptors.clear();
    _dio.interceptors.add(
      CustomInterceptor(
        dio: _dio,
        auth: config.auth,
        locale: config.locale,
        hmacRepo: HmacRepoImpl(),
        countryDelegate: config.networkCountryDelegate,
      ),
    );
    if (kDebugMode) {
      _dio.interceptors.add(LoggerInterceptor());
    }
    cachingUtils.attachCachingInterceptors(_dio);
  }

  /// **Makes any kind of http requests**
  ///
  /// Takes two generic data types [T] which must extend [BaseNetworkDeserializable] which is the data model class
  /// for the response and [K] which is the actual return type of the request
  /// for example you might have a request that returns a List of TodoItems
  /// ```dart
  /// request<TodoItem, List<TodoItem>(..);
  /// ```
  /// where TodoItem must be a subclass for [BaseNetworkDeserializable]
  ///
  /// Uses [routeConfig] object to get the path, the method, and different configurations and
  /// uses [responseType] instance of type [T] to parse the object from Json
  /// [networkOptions] contains callback used to receive progress
  ///
  /// Returns [BaseResponse] which wraps the data of type [K]
  ///
  /// Throws [NetworkError] if request is failed
  Future<K?> request<T extends BaseNetworkDeserializable, K>(
    RouteConfig routeConfig, {
    T? responseType,
  }) async {
    final headers = _setupHeaders(routeConfig);
    try {
      Response response;
      response = routeConfig.requestType == RequestType.upload
          ? await _handleUpload(routeConfig, headers)
          : await _handleRequest(routeConfig, headers);
      if (responseType != null) {
        return NetworkDecoder.shared.decode<T, K>(
          response: response,
          responseType: responseType,
        );
      }

      return response.data;
    } on NetworkError catch (exception) {
      throw exception.error ?? ServerException();
    } catch (error, stackTrace) {
      log(
        'Request Error',
        name: 'NetworkError',
        error: error,
        stackTrace: stackTrace,
      );
      throw UnexpectedException();
    }
  }

  /// Appends the required headers to the request
  ///
  /// some flags sent in this method are used only inside the interceptor and removed after being used
  /// and before the request is sent
  Map<String, dynamic> _setupHeaders(RouteConfig routeConfig) {
    /// Injects Flags Into The Headers for Interceptors to handle
    final Map<String, dynamic> headers = {};
    headers.addEntries(routeConfig.headers.entries);
    headers[HeaderConst.isTokenRequired] = routeConfig.isTokenRequired;
    headers[HeaderConst.isLanguageRequired] = config.isLanguageRequired;
    headers[HeaderConst.isCountryCodeRequired] = routeConfig.isCountryRequired;
    headers[HeaderConst.isSignatureRequired] = routeConfig.isSignatureRequired;

    return headers;
  }

  /// Handles fetching data for any [RequestType] except [RequestType.upload].
  ///
  Future<Response<dynamic>> _handleRequest(
    RouteConfig routeConfig,
    Map<String, dynamic> headers,
  ) => _dio.fetch(
    cachingUtils.cacheOptions!
        .copyWith(
          maxStale: Nullable(routeConfig.maxCacheAge),
          policy: CachePolicy.refreshForceCache,
        )
        .toOptions()
        .compose(
          BaseOptions(
            baseUrl: routeConfig.baseUrl ?? config.baseUrl,
            method: routeConfig.requestType.method,
            sendTimeout: Duration(seconds: NetworkConstants.timeout),
            validateStatus: (status) {
              return status != null && status >= 200 && status < 300;
            },
            followRedirects: true,
            contentType: 'application/json',
            receiveDataWhenStatusError: true,
            headers: headers
              ..addAll({HeaderConst.forceRefresh: routeConfig.forceRefresh}),
          ),
          routeConfig.path,
          queryParameters: routeConfig.parameters,
          data: routeConfig.body,
          onReceiveProgress:
              routeConfig.requestProgressDelegate?.onReceiveProgress,
        ),
  );

  /// Handles uploading files when [RequestType.upload]
  ///
  Future<Response<dynamic>> _handleUpload(
    RouteConfig routeConfig,
    Map<String, dynamic> headers,
  ) {
    if (routeConfig.file != null) {
      final file = MultipartFile.fromFileSync(routeConfig.file!.path);
      final formData = FormData.fromMap(routeConfig.body);
      formData.files.add(MapEntry(routeConfig.fileKeyName ?? 'file', file));

      return _dio.post(
        routeConfig.baseUrl != null
            ? routeConfig.fullUrl.toString()
            : routeConfig.path,
        options: Options(
          headers: headers,
          sendTimeout: Duration(seconds: NetworkConstants.timeout),
        ),
        data: formData,
        onSendProgress: routeConfig.requestProgressDelegate?.onReceiveProgress,
      );
    } else {
      throw Exception('Files either null or is empty');
    }
  }
}
