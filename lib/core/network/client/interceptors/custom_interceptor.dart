import 'package:dio/dio.dart';
import 'package:expense_tracker_lite/core/network/client/index.dart';
import 'package:expense_tracker_lite/core/network/utils/index.dart';

/// Custom interceptor to handle the requests and responses before they are sent to the API
/// and after they are received from the API respectively and also to handle the errors that
/// might occur during the process. It also handles the token refresh process.
///
final class CustomInterceptor extends Interceptor {
  CustomInterceptor({
    required this.dio,
    required this.hmacRepo,
    this.auth,
    this.locale,
    this.countryDelegate,
  });

  final NetworkAuthDelegate? auth;
  final NetworkLocalizationDelegate? locale;
  final NetworkCountryDelegate? countryDelegate;
  final Dio dio;
  final HmacRepo hmacRepo;

  /// Maps the errors into [NetworkError] and send it back to the target
  ///
  /// except for [NetworkErrorType.unauthorized] will lock requests and try to update the token
  /// and send the request again.
  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response != null) {
      final statusCode = err.response!.statusCode;
      final error = NetworkError.errorFromCode(
        options: err.requestOptions,
        statusCode: statusCode ?? -1,
        error: err.response!.data is String
            ? UnexpectedException()
            : ServerException.fromJson(err.response!.data, statusCode ?? -1),
        response: err.response,
      );

      return error.errorType == NetworkErrorType.unauthorized
          ? _handleUnauthorized(error, handler)
          : handler.next(error);
    } else {
      return handler.next(
        NetworkError.errorFromCode(
          options: err.requestOptions,
          statusCode:
              err.response?.statusCode ??
              NetworkErrorType.noInternetConnection.statusCode,
          error: NoInternetException(),
        ),
      );
    }
  }

  /// Verifies that the received response is valid otherwise `throw` [NetworkError] with [NetworkErrorType.responseExposed]
  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    try {
      return super.onResponse(response, handler);
    } catch (e) {
      auth?.onInvalidResponse();
      handler.reject(
        NetworkError.errorFromCode(
          options: response.requestOptions,
          statusCode: NetworkErrorType.responseExposed.statusCode,
          error: 'Response is invalid',
        ),
      );
    }
  }

  /// Injects token, language, and signKey values in header before the request is sent to the API
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.headers['Content-Type'] = 'application/json';
    options.headers['Accept'] = 'application/json';
    await _appendLanguageHeader(options.headers);
    await _appendAuthHeader(options.headers);
    await _appendCountryHeader(options.headers);
    _handleRequestSignKey(options);
    options.headers.addAll(NetworkManager.instance.config.globalHeaders);

    return super.onRequest(options, handler);
  }

  void _handleRequestSignKey(RequestOptions options) {
    if (!NetworkManager.instance.config.enableSigningKey) {
      return;
    }

    /// If the request is not required to be signed, remove the sign key from the request body
    /// and return.
    final bool isSignatureRequired =
        options.headers[HeaderConst.isSignatureRequired] as bool? ?? true;
    if (!isSignatureRequired) {
      options.headers.remove(HeaderConst.isSignatureRequired);

      return;
    }

    Map<String, dynamic> data = {};
    if (options.data is Map<String, dynamic>) {
      data = Map<String, dynamic>.from(options.data);
    } else if (options.data is FormData) {
      data = Map.fromEntries(options.data.fields);
    }

    data.remove(HeaderConst.signatureKey);

    final signature = hmacRepo.generateSignature(
      method: options.method,
      url: Uri.parse(options.uri.toString()).path,
      parameters: data,
      hmacKey: NetworkManager.instance.config.hmacKey,
    );

    data[HeaderConst.signatureKey] = signature;

    if (options.data is FormData) {
      final formData = options.data as FormData;
      formData.fields.clear();
      formData.fields.addAll(data.entries.map((e) => MapEntry(e.key, e.value)));
      options.data = formData;
    } else {
      options.data = data;
    }
  }

  Future<void> _handleUnauthorized(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    final options = error.requestOptions;
    final token = await auth?.refreshToken();
    if (token == null) {
      auth?.onRefreshFail();

      return handler.next(error);
    }
    options.headers[HeaderConst.authHeader] = 'bearer $token';

    return handler.resolve(await dio.fetch(options));
  }

  Future<void> _appendAuthHeader(Map<String, dynamic> headers) async {
    final bool isTokenRequired =
        headers[HeaderConst.isTokenRequired] as bool? ?? false;
    if (isTokenRequired) {
      final token = await auth?.getToken();
      headers[HeaderConst.authHeader] = '$token';
    }
    headers.remove(HeaderConst.isTokenRequired);
  }

  Future<void> _appendLanguageHeader(Map<String, dynamic> headers) async {
    final bool isLanguageRequired =
        headers[HeaderConst.isLanguageRequired] as bool? ?? false;
    if (isLanguageRequired) {
      final language = await locale?.getLocale();
      headers[HeaderConst.languageHeader] = language;
    }
    headers.remove(HeaderConst.isLanguageRequired);
  }

  Future<void> _appendCountryHeader(Map<String, dynamic> headers) async {
    final bool isTokenRequired =
        headers[HeaderConst.isCountryCodeRequired] as bool? ?? false;
    if (isTokenRequired) {
      final countryId = await countryDelegate?.getCountryId();
      headers[HeaderConst.countryId] = '$countryId';
    }
    headers.remove(HeaderConst.isCountryCodeRequired);
  }
}
