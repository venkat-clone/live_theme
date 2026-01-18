import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:flutter/material.dart';

import '../base_classes/DataCalss.dart';
import '../base_classes/color_class.dart';
import '../base_classes/double_class.dart';
import '../text_style_state.dart';

class ToggleButtonThemeDataState extends ThemeState<ToggleButtonsThemeData> {
  ToggleButtonThemeDataState(super.data, super.childStates);

  ToggleButtonThemeDataState.initial() : this(null, initialStates);

  @override
  ToggleButtonThemeDataState update(ToggleButtonsThemeData? newData) {
    return ToggleButtonThemeDataState(
      ToggleButtonsThemeData(

        textStyle: childStates["textStyle"]?.data,
        color: childStates["color"]?.data,
        selectedColor: childStates["selectedColor"]?.data,
        disabledColor: childStates["disabledColor"]?.data,
        fillColor: childStates["fillColor"]?.data,
        focusColor: childStates["focusColor"]?.data,
        highlightColor: childStates["highlightColor"]?.data,
        hoverColor: childStates["hoverColor"]?.data,
        splashColor: childStates["splashColor"]?.data,
        borderColor: childStates["borderColor"]?.data,
        selectedBorderColor: childStates["selectedBorderColor"]?.data,
        disabledBorderColor: childStates["disabledBorderColor"]?.data,
        borderWidth: childStates["borderWidth"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "textStyle": TextStyleState.initial(),
        "color": ColorClass(null),
        "selectedColor": ColorClass(null),
        "disabledColor": ColorClass(null),
        "fillColor": ColorClass(null),
        "focusColor": ColorClass(null),
        "highlightColor": ColorClass(null),
        "hoverColor": ColorClass(null),
        "splashColor": ColorClass(null),
        "borderColor": ColorClass(null),
        "selectedBorderColor": ColorClass(null),
        "disabledBorderColor": ColorClass(null),
        "borderWidth": DoubleClass(null),
      };
}
