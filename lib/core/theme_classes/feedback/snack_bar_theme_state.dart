
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/edge_insets_geometry_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/boolean_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';

class SnackBarThemeDataState extends ThemeState<SnackBarThemeData> {
  SnackBarThemeDataState(super.data, super.childStates);

  SnackBarThemeDataState.initial() : this(null, initialStates);

  @override
  SnackBarThemeDataState update(SnackBarThemeData? newData) {
    return SnackBarThemeDataState(
      SnackBarThemeData(
        backgroundColor: childStates["backgroundColor"]?.data,
        actionTextColor: childStates["actionTextColor"]?.data,
        disabledActionTextColor: childStates["disabledActionTextColor"]?.data,
        contentTextStyle: childStates["contentTextStyle"]?.data,
        elevation: childStates["elevation"]?.data,
        shape: childStates["shape"]?.data,
        behavior: childStates["behavior"]?.data,
        width: childStates["width"]?.data,
        insetPadding: childStates["insetPadding"]?.data,
        showCloseIcon: childStates["showCloseIcon"]?.data,
        closeIconColor: childStates["closeIconColor"]?.data,
        actionBackgroundColor: childStates["actionBackgroundColor"]?.data,
        actionOverflowThreshold: childStates["actionOverflowThreshold"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "backgroundColor": ColorClass(null),
        "actionTextColor": ColorClass(null),
        "disabledActionTextColor": ColorClass(null),
        "contentTextStyle": TextStyleState.initial(),
        "elevation": DoubleClass(null),
        "shape": ShapeBorderDataState.initial(),
        "behavior": EnumClass<SnackBarBehavior>(null, SnackBarBehavior.values),
        "width": DoubleClass(null),
        "insetPadding": EdgeInsetsGeometryState.initial(),
        "showCloseIcon": BooleanClass(null),
        "closeIconColor": ColorClass(null),
        "actionBackgroundColor": ColorClass(null),
        "actionOverflowThreshold": DoubleClass(null),
      };
}
