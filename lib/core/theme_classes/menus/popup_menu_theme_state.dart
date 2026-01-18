
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/boolean_class.dart';

class PopupMenuThemeDataState extends ThemeState<PopupMenuThemeData> {
  PopupMenuThemeDataState(super.data, super.childStates);

  PopupMenuThemeDataState.initial() : this(null, initialStates);

  @override
  PopupMenuThemeDataState update(PopupMenuThemeData? newData) {
    return PopupMenuThemeDataState(
      PopupMenuThemeData(
        color: childStates["color"]?.data,
        shape: childStates["shape"]?.data,
        elevation: childStates["elevation"]?.data,
        shadowColor: childStates["shadowColor"]?.data,
        surfaceTintColor: childStates["surfaceTintColor"]?.data,
        textStyle: childStates["textStyle"]?.data,
        labelTextStyle: childStates["labelTextStyle"]?.data != null ? WidgetStateProperty.all(childStates["labelTextStyle"]?.data) : null,
        enableFeedback: childStates["enableFeedback"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "color": ColorClass(null),
        "shape": ShapeBorderDataState.initial(),
        "elevation": DoubleClass(null),
        "shadowColor": ColorClass(null),
        "surfaceTintColor": ColorClass(null),
        "textStyle": TextStyleState.initial(),
        "labelTextStyle": TextStyleState.initial(),
        "enableFeedback": BooleanClass(null),
      };
}
