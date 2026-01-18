import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/text_theme_state.dart';
import 'package:flutter/material.dart';

class TypographyState extends ThemeState<Typography> {
  TypographyState(super.data, super.childStates);

  TypographyState.initial() : this(null, initialStates);

  @override
  TypographyState update(Typography? newData) {
    return TypographyState(
      Typography(
        black: childStates["black"]?.data,
        dense: childStates["dense"]?.data,
        tall: childStates["tall"]?.data,
        white: childStates["white"]?.data,
        englishLike: childStates["englishLike"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "black": TextThemeState.initial(),
        "dense": TextThemeState.initial(),
        "tall": TextThemeState.initial(),
        "white": TextThemeState.initial(),
        "englishLike": TextThemeState.initial(),
      };
}
