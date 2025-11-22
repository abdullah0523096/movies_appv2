import 'package:flutter/material.dart';

class InputField extends StatelessWidget {
  const InputField({super.key, required this.label, required this.icon, required this.controller});
  final String label;
  final IconData icon;
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: TextField(
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          label: Text(label),
        ),
        controller: controller,
      ),
    );
  }
}
