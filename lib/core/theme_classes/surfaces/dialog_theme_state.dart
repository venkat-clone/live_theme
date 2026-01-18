
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/edge_insets_geometry_state.dart';

class DialogThemeDataState extends ThemeState<DialogTheme> {
  DialogThemeDataState(super.data, super.childStates);

  DialogThemeDataState.initial() : this(null, initialStates);

  @override
  DialogThemeDataState update(DialogTheme? newData) {
    return DialogThemeDataState(
      DialogTheme(
        backgroundColor: childStates["backgroundColor"]?.data,
        elevation: childStates["elevation"]?.data,
        shadowColor: childStates["shadowColor"]?.data,
        surfaceTintColor: childStates["surfaceTintColor"]?.data,
        shape: childStates["shape"]?.data,
        titleTextStyle: childStates["titleTextStyle"]?.data,
        contentTextStyle: childStates["contentTextStyle"]?.data,
        actionsPadding: childStates["actionsPadding"]?.data,
        iconColor: childStates["iconColor"]?.data,
        barrierColor: childStates["barrierColor"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "backgroundColor": ColorClass(null),
        "elevation": DoubleClass(null),
        "shadowColor": ColorClass(null),
        "surfaceTintColor": ColorClass(null),
        "shape": ShapeBorderDataState.initial(),
        "titleTextStyle": TextStyleState.initial(),
        "contentTextStyle": TextStyleState.initial(),
        "actionsPadding": EdgeInsetsGeometryState.initial(),
        "iconColor": ColorClass(null),
        "barrierColor": ColorClass(null),
      };
}
