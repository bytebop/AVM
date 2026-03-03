import 'package:flutter/material.dart';

class RatioValue {
  final double x;
  final double y;
  const RatioValue(this.x, this.y);

  double get factor => y == 0 ? 0 : x / y;
  String label() => "${x.toStringAsFixed(1)}:${y.toStringAsFixed(1)}";
}

class RatioField extends StatelessWidget {
  final String label;
  final RatioValue value;
  final ValueChanged<RatioValue> onChanged;

  const RatioField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final xCtrl = TextEditingController(text: value.x.toStringAsFixed(1));
    final yCtrl = TextEditingController(text: value.y.toStringAsFixed(1));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: xCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: "X"),
                onChanged: (_) {
                  final x = double.tryParse(xCtrl.text.replaceAll(',', '.'));
                  final y = double.tryParse(yCtrl.text.replaceAll(',', '.'));
                  if (x != null && y != null) onChanged(RatioValue(x, y));
                },
              ),
            ),
            const SizedBox(width: 8),
            const Text(":"),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: yCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: "Y"),
                onChanged: (_) {
                  final x = double.tryParse(xCtrl.text.replaceAll(',', '.'));
                  final y = double.tryParse(yCtrl.text.replaceAll(',', '.'));
                  if (x != null && y != null) onChanged(RatioValue(x, y));
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}