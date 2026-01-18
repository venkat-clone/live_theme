import 'package:live_theme/feature/screen_wrapper/widgets/text_widget.dart';
import 'package:flutter/material.dart';

class SwitchWidget extends StatefulWidget {
  const SwitchWidget({
    super.key,
    required this.onChanged,
    this.value,
    required this.label,
    this.icon = Icons.layers_outlined,
  });

  final ValueChanged<bool?> onChanged;
  final bool? value;
  final String label;
  final IconData icon;

  @override
  State<SwitchWidget> createState() => _SwitchWidgetState();
}

class _SwitchWidgetState extends State<SwitchWidget> {
  bool _internalValue = false;

  @override
  void initState() {
    super.initState();
    _internalValue = widget.value ?? false;
  }

  @override
  void didUpdateWidget(SwitchWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      setState(() {
        _internalValue = widget.value ?? false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB), // Gray 50
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE5E7EB)), // Gray 200
        ),
        child: Row(
          children: [
            Icon(
              widget.icon,
              color: const Color(0xFF9CA3AF), // Gray 400
              size: 22,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                widget.label,
                style: const TextStyle(
                  color: Color(0xFF1F2937), // Gray 900
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Transform.scale(
              scale: 0.8,
              child: Switch(
                value: _internalValue,
                activeColor: Colors.white,
                activeTrackColor: const Color(0xFF6366F1), // Indigo 500
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: const Color(0xFFE5E7EB),
                onChanged: (bool value) {
                  setState(() {
                    _internalValue = value;
                  });
                  widget.onChanged(value);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
