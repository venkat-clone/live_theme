import 'package:app_demo/core/theme_classes/base_classes/double_class.dart';
import 'package:app_demo/core/theme_classes/base_classes/color_class.dart';
import 'package:flutter/material.dart';
import 'package:app_demo/core/theme_classes/base_classes/DataCalss.dart';
import 'package:app_demo/core/theme_classes/base_classes/enum_class.dart';
import 'package:app_demo/core/theme_classes/base_classes/theme_state.dart';
import 'package:app_demo/core/theme_classes/text_style_state.dart';
import 'package:flutter/material.dart';


class CardThemeState extends ThemeState<CardTheme> {
  CardThemeState(super.data, super.childStates);

  CardThemeState.initial() : this(null, initialStates);

  @override
  CardThemeState update(CardTheme? newData) {

    return CardThemeState(
      // Clip? clipBehavior,
      // Color? color,
      // Color? surfaceTintColor,
      // Color? shadowColor,
      // double? elevation,
      // EdgeInsetsGeometry? margin,
      // ShapeBorder? shape,
      // CardThemeData? data,
      // Widget? child,
      CardTheme(
        // this.clipBehavior,
        // this.color,
        // this.shadowColor,
        // this.surfaceTintColor,
        // this.elevation,
        // this.margin,
        // this.shape,
      data: CardThemeData(

      ),

      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {

  };
}
