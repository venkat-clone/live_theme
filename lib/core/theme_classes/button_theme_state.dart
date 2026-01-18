import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/color_scheme_state.dart';
import 'package:flutter/material.dart';

import 'base_classes/DataCalss.dart';
import 'base_classes/color_class.dart';
import 'base_classes/double_class.dart';
import 'base_classes/edge_insets_geometry_state.dart';
import 'text_style_state.dart';

class ButtonThemeState extends ThemeState<ButtonTheme> {
  ButtonThemeState(super.data, super.childStates);

  ButtonThemeState.initial() : this(null, initialStates);

  @override
  ButtonThemeState update(ButtonTheme? newData) {
    return ButtonThemeState(
      ButtonTheme(
        height: childStates[""]?.data,
        buttonColor: childStates[""]?.data,
        disabledColor: childStates[""]?.data,
        focusColor: childStates[""]?.data,
        highlightColor: childStates[""]?.data,
        hoverColor: childStates[""]?.data,
        splashColor: childStates[""]?.data,
        minWidth: childStates[""]?.data,
        padding: childStates[""]?.data,
        colorScheme: childStates[""]?.data,
        textTheme: childStates[""]?.data,
        materialTapTargetSize: childStates[""]?.data,
        layoutBehavior: childStates[""]?.data,
        shape: childStates[""]?.data,

        child: Column(),
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
    "padding":EdgeInsetsGeometryState.initial(),
    "colorSchema":ColorSchemeState.initial(),
    "textStyle":TextStyleState.initial(),
    "materialTapTargetSize":EnumClass<MaterialTapTargetSize>(null,MaterialTapTargetSize.values),
    "layoutBehavior":EnumClass<ButtonBarLayoutBehavior>(null,ButtonBarLayoutBehavior.values),
    "shape":BorderSideState.initial()
  };
}
