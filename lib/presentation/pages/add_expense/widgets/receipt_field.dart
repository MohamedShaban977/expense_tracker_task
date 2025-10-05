import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class ReceiptField extends HookWidget {
  final String? path;

  const ReceiptField({this.path, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Attach Receipt',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        TextFormField(
          decoration: const InputDecoration(
            hintText: 'Upload image',
            border: OutlineInputBorder(),
          ),
          enabled: false,
        ),
      ],
    );
  }
}
