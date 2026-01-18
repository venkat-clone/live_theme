import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/boolean_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/edge_insets_geometry_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/string_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/feature/color_picker/color_picker.dart';
import 'package:live_theme/feature/double_input.dart';
import 'package:live_theme/feature/enum_input.dart';
import 'package:live_theme/feature/screen_wrapper/widgets/padding_widget.dart';
import 'package:live_theme/feature/screen_wrapper/widgets/state_builder.dart';
import 'package:live_theme/feature/screen_wrapper/widgets/switch_widget.dart';
import 'package:flutter/material.dart';

class ClassBaseBuilder extends StatelessWidget {
  const ClassBaseBuilder({
    super.key,
    required this.child,
    required this.onChanged,
    required this.name,
  });

  final String name;
  final DataClass child;

  final ValueChanged<DataClass?> onChanged;

  @override
  Widget build(BuildContext context) {
    debugPrint("ClassBase Builder: rebuilding the Class :$name");

    if (child is EdgeInsetsGeometryState) {
      return PaddingWidget(
        child: (child as EdgeInsetsGeometryState),
        onChanged: onChanged,
        name: name,
      );
    }

    if (child is BooleanClass) {
      return SwitchWidget(
        onChanged: (bool? value) {
          onChanged(child.update(value));
        },
        label: name,
        value: child.data,
      );
    }

    if (child is ThemeState) {
      return StateBuilder(state: child as ThemeState, onChanged: onChanged);
    }

    if (child is ColorClass) {
      return ColorPicker(
        value: child.data,
        label: name,
        onChanged: (Color? value) {
          onChanged(child.update(value));
        },
      );
    }

    if (child is DoubleClass) {
      return DoubleInput(
        label: name,
        onChanged: (double? value) {
          onChanged(child.update(value));
        },
        value: child.data,
      );
    }

    if (child is EnumClass) {
      return EnumInput(
        label: name,
        onChanged: (value) => onChanged(child.update(value)),
        value: child.data,
        values: (child as EnumClass).values,
      );
    }

    if (child is StringClass) {
      return Text("String Builder");
    }
    return Text(child.data.toString());
  }
}

// class PaddingWidget extends StatelessWidget {
//   const PaddingWidget({super.key, required this.child});
//   final DataClass child;
//
//   @override
//   Widget build(BuildContext context) {
//     return ;
//   }
// }
