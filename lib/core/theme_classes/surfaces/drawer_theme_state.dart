
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';

class DrawerThemeDataState extends ThemeState<DrawerThemeData> {
  DrawerThemeDataState(super.data, super.childStates);

  DrawerThemeDataState.initial() : this(null, initialStates);

  @override
  DrawerThemeDataState update(DrawerThemeData? newData) {
    return DrawerThemeDataState(
      DrawerThemeData(
        backgroundColor: childStates["backgroundColor"]?.data,
        scrimColor: childStates["scrimColor"]?.data,
        elevation: childStates["elevation"]?.data,
        shadowColor: childStates["shadowColor"]?.data,
        surfaceTintColor: childStates["surfaceTintColor"]?.data,
        shape: childStates["shape"]?.data,
        width: childStates["width"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "backgroundColor": ColorClass(null),
        "scrimColor": ColorClass(null),
        "elevation": DoubleClass(null),
        "shadowColor": ColorClass(null),
        "surfaceTintColor": ColorClass(null),
        "shape": ShapeBorderDataState.initial(),
        "width": DoubleClass(null),
      };
}
