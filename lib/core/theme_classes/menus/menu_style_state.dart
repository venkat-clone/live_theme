
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/edge_insets_geometry_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';

class MenuStyleState extends ThemeState<MenuStyle> {
  MenuStyleState(super.data, super.childStates);

  MenuStyleState.initial() : this(null, initialStates);

  @override
  MenuStyleState update(MenuStyle? newData) {
    return MenuStyleState(
      MenuStyle(
        backgroundColor: childStates["backgroundColor"]?.data != null ? WidgetStateProperty.all(childStates["backgroundColor"]?.data) : null,
        shadowColor: childStates["shadowColor"]?.data != null ? WidgetStateProperty.all(childStates["shadowColor"]?.data) : null,
        surfaceTintColor: childStates["surfaceTintColor"]?.data != null ? WidgetStateProperty.all(childStates["surfaceTintColor"]?.data) : null,
        elevation: childStates["elevation"]?.data != null ? WidgetStateProperty.all(childStates["elevation"]?.data) : null,
        padding: childStates["padding"]?.data != null ? WidgetStateProperty.all(childStates["padding"]?.data) : null,
        shape: childStates["shape"]?.data != null ? WidgetStateProperty.all(childStates["shape"]?.data) : null,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "backgroundColor": ColorClass(null),
        "shadowColor": ColorClass(null),
        "surfaceTintColor": ColorClass(null),
        "elevation": DoubleClass(null),
        "padding": EdgeInsetsGeometryState.initial(),
        "shape": ShapeBorderDataState.initial(),
      };
}
