import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:flutter/material.dart';

class CardThemeState extends ThemeState<CardTheme> {
  CardThemeState(super.data, super.childStates);

  CardThemeState.initial() : this(null, initialStates);

  @override
  CardThemeState update(CardTheme? newData) {
    return CardThemeState(
      CardTheme(
        color: childStates["color"]?.data,
        shadowColor: childStates["shadowColor"]?.data,
        surfaceTintColor: childStates["surfaceTintColor"]?.data,
        elevation: childStates["elevation"]?.data,
        margin: childStates["margin"]?.data,
        shape: childStates["shape"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "color": ColorClass(null),
        "shadowColor": ColorClass(null),
        "surfaceTintColor": ColorClass(null),
        "elevation": DoubleClass(null),
        "margin": DoubleClass(null),
        "shape": ShapeBorderDataState.initial(),
      };
}
