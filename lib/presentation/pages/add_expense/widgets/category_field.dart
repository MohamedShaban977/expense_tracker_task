import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class CategoryField extends HookWidget {
  final String value;
  final ValueChanged<String> onChanged;

  const CategoryField({
    required this.value,
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Categories',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          items: const [
            DropdownMenuItem(value: 'Groceries', child: Text('Groceries')),
            DropdownMenuItem(
              value: 'Entertainment',
              child: Text('Entertainment'),
            ),
            DropdownMenuItem(value: 'Gas', child: Text('Gas')),
            DropdownMenuItem(value: 'Shopping', child: Text('Shopping')),
            DropdownMenuItem(value: 'Transport', child: Text('Transport')),
            DropdownMenuItem(value: 'Rent', child: Text('Rent')),
          ],
          onChanged: (v) => onChanged(v ?? value),
        ),
      ],
    );
  }
}
