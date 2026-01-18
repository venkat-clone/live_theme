import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';

class BottomAppBarThemeState extends ThemeState<BottomAppBarTheme> {
  BottomAppBarThemeState(super.data, super.childStates);

  BottomAppBarThemeState.initial() : this(null, initialStates);

  @override
  BottomAppBarThemeState update(BottomAppBarTheme? newData) {
    return BottomAppBarThemeState(
      BottomAppBarTheme(
        color: childStates["color"]?.data,
        elevation: childStates["elevation"]?.data,
        height: childStates["height"]?.data,
        surfaceTintColor: childStates["surfaceTintColor"]?.data,
        shadowColor: childStates["shadowColor"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "color": ColorClass(null),
        "elevation": DoubleClass(null),
        "height": DoubleClass(null),
        "surfaceTintColor": ColorClass(null),
        "shadowColor": ColorClass(null),
      };
}
