

import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/buttons/button_style_state.dart';
import 'package:flutter/material.dart';

import '../base_classes/DataCalss.dart';
import '../base_classes/color_class.dart';
import '../base_classes/double_class.dart';
import '../text_style_state.dart';

class FilledButtonThemeDataState extends ThemeState<FilledButtonThemeData> {
  FilledButtonThemeDataState(super.data, super.childStates);

  FilledButtonThemeDataState.initial() : this(null, initialStates);

  @override
  FilledButtonThemeDataState update(FilledButtonThemeData? newData) {
    return FilledButtonThemeDataState(
      FilledButtonThemeData(

      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
    "style":ButtonStyleState.initial()
  };
}
