import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class SaveButton extends HookWidget {
  final VoidCallback onPressed;

  const SaveButton({required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        child: const Text('Save', style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
