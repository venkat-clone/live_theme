
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:live_theme/core/theme_classes/inputs/input_decoration_theme_state.dart';

class DropdownMenuThemeDataState extends ThemeState<DropdownMenuThemeData> {
  DropdownMenuThemeDataState(super.data, super.childStates);

  DropdownMenuThemeDataState.initial() : this(null, initialStates);

  @override
  DropdownMenuThemeDataState update(DropdownMenuThemeData? newData) {
    return DropdownMenuThemeDataState(
      DropdownMenuThemeData(
        textStyle: childStates["textStyle"]?.data,
        inputDecorationTheme: childStates["inputDecorationTheme"]?.data,
        // menuStyle is omitted due to lack of MenuStyleState
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "textStyle": TextStyleState.initial(),
        "inputDecorationTheme": InputDecorationThemeState.initial(),
      };
}
