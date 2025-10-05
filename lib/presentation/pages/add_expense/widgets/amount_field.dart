import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class AmountField extends HookWidget {
  final TextEditingController controller;

  const AmountField({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Amount',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            hintText: '\$0.00',
            border: OutlineInputBorder(),
          ),
          validator: (v) {
            if (v == null || v.trim().isEmpty) return 'Enter amount';
            final parsed = double.tryParse(v.replaceAll(',', ''));
            if (parsed == null || parsed <= 0) return 'Enter valid amount';
            return null;
          },
        ),
      ],
    );
  }
}
