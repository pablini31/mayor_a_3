import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Widget reutilizable para campos de entrada de números
class NumberInputField extends StatelessWidget {
  final String label;
  final String hintText;
  final ValueChanged<String> onChanged;
  final TextEditingController? controller;
  final String? errorText;

  const NumberInputField({
    super.key,
    required this.label,
    required this.onChanged,
    this.hintText = 'Ej: 123.45',
    this.controller,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hintText,
            errorText: errorText,
            prefixIcon: const Icon(Icons.numbers),
            filled: true,
            fillColor: Theme.of(context).colorScheme.surface,
          ),
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.-]')),
          ],
          onChanged: onChanged,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    );
  }
}