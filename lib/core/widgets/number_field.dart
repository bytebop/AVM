import 'package:flutter/material.dart';

class NumberField extends StatelessWidget {
  final String label;
  final double? initialValue;
  final String? suffix;
  final int decimals;
  final ValueChanged<double> onChanged;

  const NumberField({
    super.key,
    required this.label,
    required this.onChanged,
    this.initialValue,
    this.suffix,
    this.decimals = 0,
  });

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(
      text: initialValue == null ? "" : initialValue!.toStringAsFixed(decimals),
    );

    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        suffixText: suffix,
      ),
      onChanged: (txt) {
        final v = double.tryParse(txt.replaceAll(',', '.'));
        if (v != null) onChanged(v);
      },
    );
  }
}