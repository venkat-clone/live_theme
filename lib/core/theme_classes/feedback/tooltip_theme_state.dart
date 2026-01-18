
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/edge_insets_geometry_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/boolean_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';

class TooltipThemeDataState extends ThemeState<TooltipThemeData> {
  TooltipThemeDataState(super.data, super.childStates);

  TooltipThemeDataState.initial() : this(null, initialStates);

  @override
  TooltipThemeDataState update(TooltipThemeData? newData) {
    return TooltipThemeDataState(
      TooltipThemeData(
        height: childStates["height"]?.data,
        padding: childStates["padding"]?.data,
        margin: childStates["margin"]?.data,
        verticalOffset: childStates["verticalOffset"]?.data,
        preferBelow: childStates["preferBelow"]?.data,
        excludeFromSemantics: childStates["excludeFromSemantics"]?.data,
        textStyle: childStates["textStyle"]?.data,
        textAlign: childStates["textAlign"]?.data,
        enableFeedback: childStates["enableFeedback"]?.data,
        triggerMode: childStates["triggerMode"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "height": DoubleClass(null),
        "padding": EdgeInsetsGeometryState.initial(),
        "margin": EdgeInsetsGeometryState.initial(),
        "verticalOffset": DoubleClass(null),
        "preferBelow": BooleanClass(null),
        "excludeFromSemantics": BooleanClass(null),
        "textStyle": TextStyleState.initial(),
        "textAlign": EnumClass<TextAlign>(null, TextAlign.values),
        "enableFeedback": BooleanClass(null),
        "triggerMode": EnumClass<TooltipTriggerMode>(null, TooltipTriggerMode.values),
      };
}
