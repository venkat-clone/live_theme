import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/feature/color_picker/color_picker.dart';

class MultipleColorPickers extends StatelessWidget {
  const MultipleColorPickers({
    super.key,
    required this.state,
    required this.onChanged,
  });

  final ThemeState state;
  final ValueChanged<DataClass?> onChanged;

  @override
  Widget build(BuildContext context) {
    // Filter only ColorClass children for a compact grid/list view
    final colorKeys = state.childStates.keys.where((key) => state.childStates[key] is ColorClass).toList();

    if (colorKeys.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: colorKeys.map((key) {
          final colorChild = state.childStates[key] as ColorClass;
          return SizedBox(
            width: 130, // Smaller fixed width for grid-like feel
            child: ColorPicker(
              label: key,
              value: colorChild.data,
              onChanged: (color) {
                onChanged(state.updateChild(key, colorChild.update(color)));
              },
            ),
          );
        }).toList(),
      ),
    );
  }
}
