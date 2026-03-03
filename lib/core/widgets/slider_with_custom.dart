import 'package:flutter/material.dart';

class SliderWithCustom extends StatelessWidget {
  final String title;
  final double min;
  final double max;
  final double sliderValue;
  final bool customEnabled;
  final double customValue;
  final ValueChanged<double> onSliderChanged;
  final ValueChanged<bool> onCustomEnabledChanged;
  final ValueChanged<double> onCustomValueChanged;
  final String unit;

  const SliderWithCustom({
    super.key,
    required this.title,
    required this.min,
    required this.max,
    required this.sliderValue,
    required this.customEnabled,
    required this.customValue,
    required this.onSliderChanged,
    required this.onCustomEnabledChanged,
    required this.onCustomValueChanged,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    final ctrl = TextEditingController(text: customValue.toStringAsFixed(2));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: Slider(
                min: min,
                max: max,
                divisions: ((max - min) / 0.1).round(),
                value: sliderValue.clamp(min, max),
                label: "${sliderValue.toStringAsFixed(2)} $unit",
                onChanged: customEnabled ? null : onSliderChanged,
              ),
            ),
            const SizedBox(width: 8),
            Text("${sliderValue.toStringAsFixed(2)} $unit"),
          ],
        ),
        Row(
          children: [
            Switch(
              value: customEnabled,
              onChanged: onCustomEnabledChanged,
            ),
            const SizedBox(width: 8),
            const Text("Custom"),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: ctrl,
                enabled: customEnabled,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: "Custom value",
                  suffixText: unit,
                ),
                onChanged: (txt) {
                  final v = double.tryParse(txt.replaceAll(',', '.'));
                  if (v != null) onCustomValueChanged(v);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}