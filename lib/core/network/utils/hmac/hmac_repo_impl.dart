import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:expense_tracker_lite/core/network/utils/index.dart';

final class HmacRepoImpl implements HmacRepo {
  @override
  String generateSignature({
    required String method,
    required String url,
    required Map<String, dynamic> parameters,
    required String hmacKey,
  }) {
    final hmacInput = generateHmacInput(
      method: method,
      url: url,
      parameters: parameters,
    );

    return generateHmacSecret(input: hmacInput, key: hmacKey);
  }

  @override
  String generateHmacInput({
    required String method,
    required String url,
    required Map<String, dynamic> parameters,
  }) {
    final List sortedParametersKeys = parameters.keys.toList()..sort();

    String hmacParams = '';

    for (var i = 0; i < sortedParametersKeys.length; i++) {
      final parameterKey = sortedParametersKeys[i];

      /// TODO(MY/AN): use string buffers instead of concatenation to improve
      /// performance.
      final paramValue = parameters[parameterKey] is List
          ? jsonEncode(parameters[parameterKey])
          : parameters[parameterKey].toString();
      // ignore: use_string_buffers
      hmacParams += '$parameterKey=$paramValue';
      if (i < sortedParametersKeys.length - 1) {
        hmacParams += '+';
      }
    }

    String hmacInput = '$method+$url';

    if (hmacParams != '') {
      hmacInput += '+$hmacParams';
    }

    return hmacInput;
  }

  @override
  String generateHmacSecret({required String input, required String key}) {
    final keyBytes = utf8.encode(key);
    final bytes = utf8.encode(input);
    final hmacSha256 = Hmac(sha256, keyBytes);
    final digest = hmacSha256.convert(bytes);

    return digest.toString();
  }
}
