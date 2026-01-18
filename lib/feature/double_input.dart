import 'package:live_theme/feature/screen_wrapper/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DoubleInput extends StatefulWidget {
  const DoubleInput({
    super.key,
    required this.onChanged,
    this.value,
    this.min = 0.0,
    this.max = 100.0,
    this.step,
    this.label,
    this.unit = "px",
  });

  final ValueChanged<double?> onChanged;
  final double? value;
  final double min;
  final double max;
  final double? step;
  final String? label;
  final String unit;

  @override
  State<DoubleInput> createState() => _DoubleInputState();
}

class _DoubleInputState extends State<DoubleInput> {
  late TextEditingController _controller;
  double? _internalValue;

  @override
  void initState() {
    super.initState();
    _internalValue = widget.value;
    _controller = TextEditingController(
      text: _internalValue != null ? _internalValue!.toStringAsFixed(0) : '',
    );
  }

  @override
  void didUpdateWidget(DoubleInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value && widget.value != _internalValue) {
      setState(() {
        _internalValue = widget.value;
        final newText = _internalValue != null ? _internalValue!.toStringAsFixed(0) : '';
        if (_controller.text != newText) {
          _controller.text = newText;
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double get _step => widget.step ?? (widget.max - widget.min) / 100.0;

  void _updateValue(double? newValue, {bool updateText = true}) {
    double? clampedValue;
    if (newValue != null) {
      clampedValue = newValue.clamp(widget.min, widget.max);
    }

    setState(() {
      _internalValue = clampedValue;
      if (updateText) {
        final newText = _internalValue != null ? _internalValue!.toStringAsFixed(0) : '';
        if (_controller.text != newText) {
          _controller.text = newText;
        }
      }
    });

    widget.onChanged(_internalValue);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextWidget(text: widget.label ?? "Value"),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF), // Light blue
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  "${(_internalValue ?? 0).toStringAsFixed(0)}${widget.unit}",
                  style: const TextStyle(
                    color: Color(0xFF3B82F6), // Blue 500
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 4,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                    overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
                    activeTrackColor: const Color(0xFF6366F1), // Indigo 500
                    inactiveTrackColor: Colors.grey.shade200,
                    thumbColor: const Color(0xFF6366F1),
                  ),
                  child: Slider(
                    value: (_internalValue ?? widget.min).clamp(widget.min, widget.max),
                    min: widget.min,
                    max: widget.max,
                    onChanged: (val) => _updateValue(val),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
