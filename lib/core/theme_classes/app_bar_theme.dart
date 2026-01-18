import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:flutter/material.dart';

import 'base_classes/DataCalss.dart';
import 'base_classes/color_class.dart';
import 'base_classes/double_class.dart';
import 'text_style_state.dart';

class AppBarThemeState extends ThemeState<AppBarTheme> {
  AppBarThemeState(super.data, super.childStates);

  AppBarThemeState.initial() : this(null, initialStates);

  @override
  AppBarThemeState update(AppBarTheme? newData) {
    return AppBarThemeState(
      AppBarTheme(
        backgroundColor: childStates["backgroundColor"]?.data,
        elevation: childStates["elevation"]?.data,
        foregroundColor: childStates["foregroundColor"]?.data,
        leadingWidth: childStates["leadingWidth"]?.data,
        scrolledUnderElevation: childStates["scrolledUnderElevation"]?.data,
        shadowColor: childStates["shadowColor"]?.data,
        surfaceTintColor: childStates["surfaceTintColor"]?.data,
        titleSpacing: childStates["titleSpacing"]?.data,
        titleTextStyle: childStates["titleTextStyle"]?.data,
        toolbarTextStyle: childStates["toolbarTextStyle"]?.data,
        toolbarHeight: childStates["toolbarHeight"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "backgroundColor": ColorClass(null),
        "elevation": DoubleClass(null),
        "foregroundColor": ColorClass(null),
        "leadingWidth": DoubleClass(null),
        "scrolledUnderElevation": DoubleClass(null),
        "shadowColor": ColorClass(null),
        "surfaceTintColor": ColorClass(null),
        "titleSpacing": DoubleClass(null),
        "titleTextStyle": TextStyleState.initial(),
        "toolbarTextStyle": TextStyleState.initial(),
        "toolbarHeight": DoubleClass(null),
      };
}
