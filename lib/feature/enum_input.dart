import 'package:live_theme/feature/screen_wrapper/widgets/text_widget.dart';
import 'package:flutter/material.dart';

class EnumInput extends StatefulWidget {
  const EnumInput({
    super.key,
    required this.onChanged,
    required this.values,
    this.value,
    this.label,
  });

  final ValueChanged<dynamic?> onChanged;
  final dynamic? value;
  final List<dynamic> values;
  final String? label;

  @override
  State<EnumInput> createState() => _EnumInputState();
}

class _EnumInputState extends State<EnumInput> {
  dynamic? _internalValue;

  @override
  void initState() {
    super.initState();
    _internalValue = widget.value;
  }

  @override
  void didUpdateWidget(EnumInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      setState(() {
        _internalValue = widget.value;
      });
    }
  }

  void _updateValue(dynamic? newValue) {
    setState(() {
      _internalValue = newValue;
    });
    widget.onChanged(_internalValue);
  }

  String _formatValue(dynamic? val) {
    if (val == null) return "N/A";
    final str = val.toString();
    if (str.contains('.')) {
      return str.split('.').last;
    }
    return str;
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("EnumInput: build debugBuild ${_internalValue}");
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.label != null) ...[
            TextWidget(
              text: widget.label!.toUpperCase(),
              color: const Color(0xFF6B7280), // Slate 500
            ),
            const SizedBox(height: 8),
          ],
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB), // Gray 50
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE5E7EB)), // Gray 200
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<dynamic>(
                value: _internalValue,
                isExpanded: true,
                icon: const Icon(Icons.expand_more, color: Color(0xFF9CA3AF), size: 20),
                style: const TextStyle(
                  color: Color(0xFF1F2937), // Gray 900
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
                dropdownColor: Colors.white,
                borderRadius: BorderRadius.circular(8),
                items: [
                  DropdownMenuItem(
                    value: null,
                    child: const Text("N/A"),
                  ),
                  ...widget.values.map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(_formatValue(e)),
                    ),
                  ),
                ],
                onChanged: _updateValue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
