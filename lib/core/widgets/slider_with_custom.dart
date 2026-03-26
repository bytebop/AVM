import 'package:flutter/material.dart';

class SliderWithCustom extends StatefulWidget {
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
  State<SliderWithCustom> createState() => _SliderWithCustomState();
}

class _SliderWithCustomState extends State<SliderWithCustom> {
  late double _sliderValue;
  late final TextEditingController _customController;
  late final FocusNode _customFocusNode;
  bool _dragging = false;

  @override
  void initState() {
    super.initState();
    _sliderValue = widget.sliderValue.clamp(widget.min, widget.max);
    _customController = TextEditingController(text: widget.customValue.toStringAsFixed(2));
    _customFocusNode = FocusNode();
  }

  @override
  void didUpdateWidget(covariant SliderWithCustom oldWidget) {
    super.didUpdateWidget(oldWidget);
    final incomingSlider = widget.sliderValue.clamp(widget.min, widget.max);
    if (!_dragging && (incomingSlider - _sliderValue).abs() > 0.0001) {
      _sliderValue = incomingSlider;
    }

    final incomingCustom = widget.customValue.toStringAsFixed(2);
    if (!_customFocusNode.hasFocus && _customController.text != incomingCustom) {
      _customController.value = TextEditingValue(
        text: incomingCustom,
        selection: TextSelection.collapsed(offset: incomingCustom.length),
      );
    }
  }

  @override
  void dispose() {
    _customController.dispose();
    _customFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.title, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: Slider(
                min: widget.min,
                max: widget.max,
                divisions: ((widget.max - widget.min) / 0.1).round(),
                value: _sliderValue,
                label: "${_sliderValue.toStringAsFixed(2)} ${widget.unit}",
                onChangeStart: widget.customEnabled
                    ? null
                    : (_) => setState(() {
                          _dragging = true;
                        }),
                onChanged: widget.customEnabled
                    ? null
                    : (v) => setState(() {
                          _sliderValue = v;
                        }),
                onChangeEnd: widget.customEnabled
                    ? null
                    : (v) {
                        setState(() {
                          _dragging = false;
                          _sliderValue = v;
                        });
                        widget.onSliderChanged(v);
                      },
              ),
            ),
            const SizedBox(width: 8),
            Text("${_sliderValue.toStringAsFixed(2)} ${widget.unit}"),
          ],
        ),
        Row(
          children: [
            Switch(
              value: widget.customEnabled,
              onChanged: widget.onCustomEnabledChanged,
            ),
            const SizedBox(width: 8),
            const Text("Custom"),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: _customController,
                focusNode: _customFocusNode,
                enabled: widget.customEnabled,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: "Custom value",
                  suffixText: widget.unit,
                ),
                onChanged: (txt) {
                  final v = double.tryParse(txt.replaceAll(',', '.'));
                  if (v != null) widget.onCustomValueChanged(v);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
