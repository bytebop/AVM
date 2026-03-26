import 'package:flutter/material.dart';

class NumberField extends StatefulWidget {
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
  State<NumberField> createState() => _NumberFieldState();
}

class _NumberFieldState extends State<NumberField> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _controller = TextEditingController(text: _format(widget.initialValue));
  }

  @override
  void didUpdateWidget(covariant NumberField oldWidget) {
    super.didUpdateWidget(oldWidget);
    final updatedText = _format(widget.initialValue);
    if (!_focusNode.hasFocus && _controller.text != updatedText) {
      _controller.value = TextEditingValue(
        text: updatedText,
        selection: TextSelection.collapsed(offset: updatedText.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  String _format(double? value) {
    if (value == null) return '';
    return value.toStringAsFixed(widget.decimals);
  }

  void _notifyIfValid(String text) {
    final parsed = double.tryParse(text.replaceAll(',', '.'));
    if (parsed != null) {
      widget.onChanged(parsed);
    }
  }

  void _submitNow(String text) {
    final parsed = double.tryParse(text.replaceAll(',', '.'));
    if (parsed != null) {
      widget.onChanged(parsed);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      focusNode: _focusNode,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: widget.label,
        suffixText: widget.suffix,
      ),
      onChanged: _notifyIfValid,
      onSubmitted: _submitNow,
    );
  }
}
