import 'package:live_theme/core/theme_classes/base_classes/boolean_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/edge_insets_geometry_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:flutter/material.dart';

import '../base_classes/DataCalss.dart';
import '../base_classes/color_class.dart';
import '../base_classes/double_class.dart';
import '../text_style_state.dart';

class FloatingActionButtonThemeDataState extends ThemeState<FloatingActionButtonThemeData> {
  FloatingActionButtonThemeDataState(super.data, super.childStates);

  FloatingActionButtonThemeDataState.initial() : this(null, initialStates);

  @override
  FloatingActionButtonThemeDataState update(FloatingActionButtonThemeData? newData) {
    return FloatingActionButtonThemeDataState(
      FloatingActionButtonThemeData(
        foregroundColor: childStates["foregroundColor"]?.data,
        backgroundColor: childStates["backgroundColor"]?.data,
        focusColor: childStates["focusColor"]?.data,
        hoverColor: childStates["hoverColor"]?.data,
        splashColor: childStates["splashColor"]?.data,
        elevation: childStates["elevation"]?.data,
        focusElevation: childStates["focusElevation"]?.data,
        hoverElevation: childStates["hoverElevation"]?.data,
        disabledElevation: childStates["disabledElevation"]?.data,
        highlightElevation: childStates["highlightElevation"]?.data,
        shape: childStates["shape"]?.data,
        enableFeedback: childStates["enableFeedback"]?.data,
        iconSize: childStates["iconSize"]?.data,
        extendedIconLabelSpacing: childStates["extendedIconLabelSpacing"]?.data,
        extendedPadding: childStates["extendedPadding"]?.data,
        extendedTextStyle: childStates["extendedTextStyle"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "foregroundColor": ColorClass(null),
        "backgroundColor": ColorClass(null),
        "focusColor": ColorClass(null),
        "hoverColor": ColorClass(null),
        "splashColor": ColorClass(null),
        "elevation": DoubleClass(null),
        "focusElevation": DoubleClass(null),
        "hoverElevation": DoubleClass(null),
        "disabledElevation": DoubleClass(null),
        "highlightElevation": DoubleClass(null),
        "shape": ShapeBorderDataState.initial(),
        "enableFeedback": BooleanClass(null),
        "iconSize": DoubleClass(null),
        "extendedIconLabelSpacing": DoubleClass(null),
        "extendedPadding": EdgeInsetsGeometryState.initial(),
        "extendedTextStyle": TextStyleState.initial(),
      };
}
