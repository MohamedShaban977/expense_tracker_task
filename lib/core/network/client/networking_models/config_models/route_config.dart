import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:expense_tracker_lite/core/network/client/index.dart';

/// Blueprint for request data
///
base class RouteConfig extends Equatable {
  /// The base url of the end point
  final String? baseUrl;
  final String path;

  /// Used only if [requestType] is [RequestType.upload] otherwise it's ignored.
  final File? file;

  /// Used as the key for file in the request body
  final String? fileKeyName;

  /// Required field which decides the type of the request
  final RequestType requestType;
  final Map<String, String> headers;

  /// Used as query parameters
  final Map<String, dynamic> parameters;

  /// The request body ignored if [requestType] value is [RequestType.get]
  final Map<String, dynamic> body;

  /// The request progress delegate to be used to track the progress of the request.
  /// The default value is null.
  final RequestProgressDelegate? requestProgressDelegate;

  /// If true, the request will be sent to the server with the token in the headers.
  /// The default value is true.
  final bool isTokenRequired;

  /// If true, the request will be sent to the server and the response will be cached
  /// for future use.
  final bool forceRefresh;

  /// The maximum age of the cache to be used in case of [forceRefresh] is false.
  /// The default value is [Duration.zero] which means the cache will be ignored.
  ///
  /// If the cache is older than this value, the request will be sent to the server
  /// and the response will be cached for future use.
  final Duration? maxCacheAge;

  /// If true, the request will be sent to the server with the country id in
  /// the headers.
  final bool isCountryRequired;

  /// If true, the request will be sent to the server with the signature in
  /// the body.
  final bool isSignatureRequired;

  const RouteConfig({
    this.baseUrl,
    required this.path,
    this.file,
    this.fileKeyName,
    required this.requestType,
    this.headers = const <String, String>{},
    this.body = const <String, dynamic>{},
    this.requestProgressDelegate,
    this.isTokenRequired = true,
    this.parameters = const {},
    this.forceRefresh = false,
    this.maxCacheAge = Duration.zero,
    this.isCountryRequired = false,
    this.isSignatureRequired = true,
  });

  /// Returns full path with query
  Uri get fullUrl => Uri.parse('$baseUrl/$path');

  /// Returns copy of current object with any of the parameters
  RouteConfig copyWith({
    RequestType? requestType,
    String? baseUrl,
    String? path,
    File? file,
    String? fileKeyName,
    Map<String, String>? headers,
    Map<String, dynamic>? parameters,
  }) => RouteConfig(
    baseUrl: baseUrl ?? this.baseUrl,
    path: path ?? this.path,
    file: file ?? this.file,
    fileKeyName: fileKeyName ?? this.fileKeyName,
    requestType: requestType ?? this.requestType,
    headers: headers ?? this.headers,
    parameters: parameters ?? this.parameters,
  );

  @override
  List<Object?> get props => [
    baseUrl,
    path,
    file,
    fileKeyName,
    requestType,
    headers,
    parameters,
    forceRefresh,
    maxCacheAge,
  ];
}
