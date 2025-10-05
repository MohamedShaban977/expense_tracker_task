import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class NoteField extends HookWidget {
  final TextEditingController controller;

  const NoteField({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Note',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Optional note',
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }
}
