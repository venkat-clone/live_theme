import 'package:live_theme/core/theme_classes/base_classes/boolean_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';

class IconThemeDataState extends ThemeState<IconThemeData> {
  IconThemeDataState(super.data, super.childStates);

  IconThemeDataState.initial() : this(null, initialStates);

  @override
  IconThemeDataState update(IconThemeData? newData) {
    return IconThemeDataState(
      IconThemeData(
        color: childStates["color"]?.data,
        size: childStates["size"]?.data,
        applyTextScaling: childStates["applyTextScaling"]?.data,
        fill: childStates["fill"]?.data,
        grade: childStates["grade"]?.data,
        opacity: childStates["opacity"]?.data,
        opticalSize: childStates["opticalSize"]?.data,
        weight: childStates["weight"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "color": ColorClass(null),
        "size": DoubleClass(null),
        "applyTextScaling": BooleanClass(null),
        "fill": DoubleClass(null),
        "grade": DoubleClass(null),
        "opacity": DoubleClass(null),
        "opticalSize": DoubleClass(null),
        "weight": DoubleClass(null),
      };
}
