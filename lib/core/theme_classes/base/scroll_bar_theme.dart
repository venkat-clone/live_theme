import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:flutter/material.dart';


class ScrollBarThemeState extends ThemeState<ScrollbarTheme> {
  ScrollBarThemeState(super.data, super.childStates);

  ScrollBarThemeState.initial() : this(null, initialStates);

  @override
  ScrollBarThemeState update(ScrollbarTheme? newData) {
    return ScrollBarThemeState(
      ScrollbarTheme(
      data: ScrollbarThemeData(
        thickness: WidgetStateProperty.fromMap({
          WidgetState.disabled:childStates["disabled"]?.data,
          WidgetState.error:childStates["error"]?.data,
          WidgetState.dragged:childStates["dragged"]?.data,
          WidgetState.focused:childStates["focused"]?.data,
          WidgetState.hovered:childStates["hovered"]?.data,
          WidgetState.pressed:childStates["pressed"]?.data,
          WidgetState.scrolledUnder:childStates["Under"]?.data,
          WidgetState.selected:childStates["selected"]?.data,

        })
      ), child: SizedBox(),
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {

  };
}
