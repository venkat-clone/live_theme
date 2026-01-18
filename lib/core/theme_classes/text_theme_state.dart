import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:flutter/material.dart';

class TextThemeState extends ThemeState<TextTheme> {

  TextThemeState(super.data, super.childStates);

  TextThemeState.initial() : this(null, initialChildStates);

  @override
  DataClass<TextTheme> update(TextTheme? newData) {
    return TextThemeState(TextTheme(

      displayLarge: childStates["displayLarge"]?.data,
      displayMedium: childStates["displayMedium"]?.data,
      displaySmall: childStates["displaySmall"]?.data,

      bodyLarge: childStates["bodyLarge"]?.data,
      bodyMedium: childStates["bodyMedium"]?.data,
      bodySmall: childStates["bodySmall"]?.data,

      headlineLarge: childStates["headlineLarge"]?.data,
      headlineMedium: childStates["headlineMedium"]?.data,
      headlineSmall: childStates["headlineSmall"]?.data,

      titleLarge: childStates["titleLarge"]?.data,
      titleMedium: childStates["titleMedium"]?.data,
      titleSmall: childStates["titleSmall"]?.data,

      labelLarge: childStates["labelLarge"]?.data,
      labelMedium: childStates["labelMedium"]?.data,
      labelSmall: childStates["labelSmall"]?.data,
    ), childStates);
  }


  static Map<String, DataClass> initialChildStates = {
    "displayLarge": TextStyleState.initial(),
    "displayMedium": TextStyleState.initial(),
    "displaySmall": TextStyleState.initial(),

    "bodyLarge": TextStyleState.initial(),
    "bodyMedium": TextStyleState.initial(),
    "bodySmall": TextStyleState.initial(),


    "headlineLarge": TextStyleState.initial(),
    "headlineMedium": TextStyleState.initial(),
    "headlineSmall": TextStyleState.initial(),

    "titleLarge": TextStyleState.initial(),
    "titleMedium": TextStyleState.initial(),
    "titleSmall": TextStyleState.initial(),

    "labelLarge": TextStyleState.initial(),
    "labelMedium": TextStyleState.initial(),
    "labelSmall": TextStyleState.initial(),
  };
}
