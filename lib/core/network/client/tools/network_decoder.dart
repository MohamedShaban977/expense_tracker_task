import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:expense_tracker_lite/core/network/client/index.dart';

/// Wraps all related network decoding method
final class NetworkDecoder {
  static NetworkDecoder shared = NetworkDecoder();

  /// Decodes `Map<String, dynamic>` / `List<dynamic>` into given object of type [K] wrapped in [BaseResponse]
  ///
  /// [responseType] of type [T] is used to map the json object to data model and must a subclass of [BaseNetworkDeserializable]
  /// [responseType] must be provided which is instance of type T used to call `fromJson()` method
  /// throws [TypeError] when dynamic type error happens.
  K? decode<T extends BaseNetworkDeserializable, K>({
    required Response<dynamic> response,
    required T responseType,
  }) {
    try {
      final data = response.data as Map<String, dynamic>;

      if (data['data'] != null && data['data'] is List) {
        final List list = data['data'] as List;

        return List<T>.from(
              list
                  .map(
                    (item) =>
                        responseType.fromJson(item as Map<String, dynamic>),
                  )
                  .toList(),
            )
            as K?;
      } else {
        return responseType.fromJson(data) as K?;
      }
    } catch (e, stackTrace) {
      log(
        'Decoding Error',
        name: 'NetworkError',
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }
}
