import 'package:live_theme/core/theme_classes/base_classes/boolean_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/edge_insets_geometry_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:flutter/material.dart';

import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';


class InputDecorationThemeState extends ThemeState<InputDecorationTheme> {
  InputDecorationThemeState(super.data, super.childStates);

  InputDecorationThemeState.initial() : this(null, initialStates);
  //     this.activeIndicatorBorder,
  //     this.outlineBorder,
  //     this.focusColor,
  //     this.hoverColor,
  //     this.errorBorder,
  //     this.focusedBorder,
  //     this.focusedErrorBorder,
  //     this.disabledBorder,
  //     this.enabledBorder,
  @override
  InputDecorationThemeState update(InputDecorationTheme? newData) {
    return InputDecorationThemeState(
      InputDecorationTheme(
        border: childStates["border"]?.data,
        labelStyle: childStates["labelStyle"]?.data,
        floatingLabelStyle: childStates["floatingLabelStyle"]?.data,
        helperStyle: childStates["helperStyle"]?.data,
        helperMaxLines: childStates["helperMaxLines"]?.data?.toInt(),
        hintStyle: childStates["hintStyle"]?.data,
        errorStyle: childStates["errorStyle"]?.data,
        errorMaxLines: childStates["errorMaxLines"]?.data?.toInt(),
        floatingLabelBehavior: childStates["floatingLabelBehavior"]?.data ?? FloatingLabelBehavior.auto,
        floatingLabelAlignment: childStates["floatingLabelAlignment"]?.data ?? FloatingLabelAlignment.start,
        isDense: childStates["isDense"]?.data ?? false,
        contentPadding: childStates["contentPadding"]?.data,
        isCollapsed: childStates["isCollapsed"]?.data ?? false,
        iconColor: childStates["iconColor"]?.data,
        prefixStyle: childStates["prefixStyle"]?.data,
        prefixIconColor: childStates["prefixIconColor"]?.data,
        suffixStyle: childStates["suffixStyle"]?.data,
        suffixIconColor: childStates["suffixIconColor"]?.data,
        counterStyle: childStates["counterStyle"]?.data,
        filled: childStates["filled"]?.data ?? false,
        fillColor: childStates["fillColor"]?.data,
        activeIndicatorBorder: childStates["activeIndicatorBorder"]?.data,
        outlineBorder: childStates["outlineBorder"]?.data,
        focusColor: childStates["focusColor"]?.data,
        hoverColor: childStates["hoverColor"]?.data,
        alignLabelWithHint: childStates["alignLabelWithHint"]?.data ?? false,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
    "labelStyle": TextStyleState.initial(),
    "floatingLabelStyle": TextStyleState.initial(),
    "helperStyle": TextStyleState.initial(),
    "helperMaxLines": DoubleClass(null),
    "hintStyle": TextStyleState.initial(),
    "errorStyle": TextStyleState.initial(),
    "errorMaxLines": DoubleClass(null),
    "floatingLabelBehavior": EnumClass<FloatingLabelBehavior>(null, FloatingLabelBehavior.values),
    "floatingLabelAlignment": EnumClass<FloatingLabelAlignment>(null, [FloatingLabelAlignment.start, FloatingLabelAlignment.center]),
    "isDense": BooleanClass(null),
    "contentPadding": EdgeInsetsGeometryState.initial(),
    "isCollapsed": BooleanClass(null),
    "iconColor": ColorClass(null),
    "prefixStyle": TextStyleState.initial(),
    "prefixIconColor": ColorClass(null),
    "suffixStyle": TextStyleState.initial(),
    "suffixIconColor": ColorClass(null),
    "counterStyle": TextStyleState.initial(),
    "filled": BooleanClass(null),
    "fillColor": ColorClass(null),
    "activeIndicatorBorder": BorderSideState.initial(),
    "outlineBorder": BorderSideState.initial(),
    "focusColor": ColorClass(null),
    "hoverColor": ColorClass(null),
    "alignLabelWithHint": BooleanClass(null),
    "border":BorderSideState.initial()
  };
}
