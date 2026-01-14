

import 'package:app_demo/core/theme_classes/base_classes/theme_state.dart';
import 'package:app_demo/core/theme_classes/buttons/button_style_state.dart';
import 'package:flutter/material.dart';

import '../base_classes/DataCalss.dart';
import '../base_classes/color_class.dart';
import '../base_classes/double_class.dart';
import '../text_style_state.dart';

class IconButtonThemeDataState extends ThemeState<IconButtonThemeData> {
  IconButtonThemeDataState(super.data, super.childStates);

  IconButtonThemeDataState.initial() : this(null, initialStates);

  @override
  IconButtonThemeDataState update(IconButtonThemeData? newData) {
    return IconButtonThemeDataState(
      IconButtonThemeData(

        style: childStates["style"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
    "style":ButtonStyleState.initial()

  };
}
