
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';

class DividerThemeDataState extends ThemeState<DividerThemeData> {
  DividerThemeDataState(super.data, super.childStates);

  DividerThemeDataState.initial() : this(null, initialStates);

  @override
  DividerThemeDataState update(DividerThemeData? newData) {
    return DividerThemeDataState(
      DividerThemeData(
        color: childStates["color"]?.data,
        space: childStates["space"]?.data,
        thickness: childStates["thickness"]?.data,
        indent: childStates["indent"]?.data,
        endIndent: childStates["endIndent"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "color": ColorClass(null),
        "space": DoubleClass(null),
        "thickness": DoubleClass(null),
        "indent": DoubleClass(null),
        "endIndent": DoubleClass(null),
      };
}
