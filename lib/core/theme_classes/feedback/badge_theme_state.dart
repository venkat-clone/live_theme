import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:flutter/material.dart';

class BadgeThemeState extends ThemeState<BadgeThemeData> {
  BadgeThemeState(super.data, super.childStates);

  BadgeThemeState.initial() : this(null, initialStates);

  @override
  BadgeThemeState update(BadgeThemeData? newData) {
    return BadgeThemeState(
      BadgeThemeData(
        backgroundColor: childStates["backgroundColor"]?.data,
        textColor: childStates["textColor"]?.data,
        smallSize: childStates["smallSize"]?.data,
        largeSize: childStates["largeSize"]?.data,
        textStyle: childStates["textStyle"]?.data,
        padding: childStates["padding"]?.data,
        alignment: childStates["alignment"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "backgroundColor": ColorClass(null),
        "textColor": ColorClass(null),
        "smallSize": DoubleClass(null),
        "largeSize": DoubleClass(null),
        "textStyle": TextStyleState.initial(),
        "padding": DoubleClass(null), // Simplified for now
        "alignment": DoubleClass(null), // Simplified for now
      };
}
