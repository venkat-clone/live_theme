

import 'package:app_demo/core/theme_classes/base_classes/theme_state.dart';
import 'package:app_demo/core/theme_classes/buttons/button_style_state.dart';
import 'package:flutter/material.dart';

import '../base_classes/DataCalss.dart';
import '../base_classes/color_class.dart';
import '../base_classes/double_class.dart';
import '../text_style_state.dart';

class SegmentedButtonThemeDataState extends ThemeState<SegmentedButtonThemeData> {
  SegmentedButtonThemeDataState(super.data, super.childStates);

  SegmentedButtonThemeDataState.initial() : this(null, initialStates);

  @override
  SegmentedButtonThemeDataState update(SegmentedButtonThemeData? newData) {
    return SegmentedButtonThemeDataState(
      SegmentedButtonThemeData(
        style: childStates["style"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
    "style":ButtonStyleState.initial()

  };
}
