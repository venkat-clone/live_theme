
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';

class TextSelectionThemeDataState extends ThemeState<TextSelectionThemeData> {
  TextSelectionThemeDataState(super.data, super.childStates);

  TextSelectionThemeDataState.initial() : this(null, initialStates);

  @override
  TextSelectionThemeDataState update(TextSelectionThemeData? newData) {
    return TextSelectionThemeDataState(
      TextSelectionThemeData(
        cursorColor: childStates["cursorColor"]?.data,
        selectionColor: childStates["selectionColor"]?.data,
        selectionHandleColor: childStates["selectionHandleColor"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "cursorColor": ColorClass(null),
        "selectionColor": ColorClass(null),
        "selectionHandleColor": ColorClass(null),
      };
}
