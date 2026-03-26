import 'package:flutter/material.dart';

class RatioValue {
  final double x;
  final double y;
  const RatioValue(this.x, this.y);

  double get factor => y == 0 ? 0 : x / y;
  String label() => "${x.toStringAsFixed(1)}:${y.toStringAsFixed(1)}";
}

class RatioField extends StatefulWidget {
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
  State<RatioField> createState() => _RatioFieldState();
}

class _RatioFieldState extends State<RatioField> {
  late final TextEditingController _xCtrl;
  late final TextEditingController _yCtrl;
  late final FocusNode _xFocusNode;
  late final FocusNode _yFocusNode;

  @override
  void initState() {
    super.initState();
    _xCtrl = TextEditingController(text: widget.value.x.toStringAsFixed(1));
    _yCtrl = TextEditingController(text: widget.value.y.toStringAsFixed(1));
    _xFocusNode = FocusNode();
    _yFocusNode = FocusNode();
  }

  @override
  void didUpdateWidget(covariant RatioField oldWidget) {
    super.didUpdateWidget(oldWidget);
    final xText = widget.value.x.toStringAsFixed(1);
    final yText = widget.value.y.toStringAsFixed(1);

    if (!_xFocusNode.hasFocus && _xCtrl.text != xText) {
      _xCtrl.value = TextEditingValue(
        text: xText,
        selection: TextSelection.collapsed(offset: xText.length),
      );
    }

    if (!_yFocusNode.hasFocus && _yCtrl.text != yText) {
      _yCtrl.value = TextEditingValue(
        text: yText,
        selection: TextSelection.collapsed(offset: yText.length),
      );
    }
  }

  @override
  void dispose() {
    _xCtrl.dispose();
    _yCtrl.dispose();
    _xFocusNode.dispose();
    _yFocusNode.dispose();
    super.dispose();
  }

  void _notifyIfValid() {
    final x = double.tryParse(_xCtrl.text.replaceAll(',', '.'));
    final y = double.tryParse(_yCtrl.text.replaceAll(',', '.'));
    if (x != null && y != null) {
      widget.onChanged(RatioValue(x, y));
    }
  }

  void _submitNow() {
    final x = double.tryParse(_xCtrl.text.replaceAll(',', '.'));
    final y = double.tryParse(_yCtrl.text.replaceAll(',', '.'));
    if (x != null && y != null) {
      widget.onChanged(RatioValue(x, y));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _xCtrl,
                focusNode: _xFocusNode,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: "X"),
                onChanged: (_) => _notifyIfValid(),
                onSubmitted: (_) => _submitNow(),
              ),
            ),
            const SizedBox(width: 8),
            const Text(":"),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _yCtrl,
                focusNode: _yFocusNode,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: "Y"),
                onChanged: (_) => _notifyIfValid(),
                onSubmitted: (_) => _submitNow(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
