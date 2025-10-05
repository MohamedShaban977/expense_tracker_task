// ignore_for_file: leading_newlines_in_multiline_strings

import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:expense_tracker_lite/core/network/client/index.dart';

final class LoggerInterceptor extends QueuedInterceptorsWrapper {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    log(
      "🤬 ${DateTime.now()} >>> [${err.response?.statusCode ?? -1}] [${err.requestOptions.method}] ${err.requestOptions.uri} >>> ",
      name: "NetworkError",
    );
    log(
      '╔🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬',
      name: 'NetworkError',
    );
    log('║ Time: ${DateTime.now()}', name: 'NetworkError');
    log(
      '║ Endpoint: ${err.requestOptions.method} ${err.requestOptions.uri}',
      name: 'NetworkError',
    );
    log(
      '║ Error: [${(err as NetworkError).errorType}] ${err.response?.statusCode ?? -1}: ${err.error}',
      name: 'NetworkError',
    );
    log(
      '╚🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬🤬',
      name: 'NetworkError',
    );

    return handler.next(err);
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    log(
      "🚀 ${DateTime.now()} >>> [${options.method}] ${options.uri} >>> ",
      name: "Request",
    );
    log(
      '╔🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀',
      name: 'Request',
    );
    log('║ Time: ${DateTime.now()}', name: 'Request');
    log('║ Request: ${options.method} ${options.uri}', name: 'Request');
    log('║ Headers:', name: 'Request');
    options.headers.forEach((key, value) {
      log('║ $key: $value', name: 'Request');
    });
    log('║ Request Body: ${options.data}', name: 'Request');
    log(
      '╚🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀🚀',
      name: 'Request',
    );

    return handler.next(options); //continue
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    log(
      "✅ ${DateTime.now()} >>> [${response.statusCode ?? -1}] [${response.requestOptions.method}] ${response.requestOptions.uri} >>> ",
      name: "Response",
    );
    log('╔✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅', name: 'Response');
    log('║ Time: ${DateTime.now()}', name: 'Response');
    log(
      '║ Endpoint: ${response.requestOptions.method} ${response.requestOptions.uri}',
      name: 'Response',
    );
    log(
      '║ Server Response Date: ${response.headers['date']}',
      name: 'Response',
    );
    log(
      '║ Response Body [code ${response.statusCode}]: ${response.data}',
      name: 'Response',
    );
    log('╚✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅', name: 'Response');

    return handler.next(response);
  }
}
