

import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:flutter/material.dart';



class ButtonStyleState extends ThemeState<ButtonStyle> {
  ButtonStyleState(super.data, super.childStates);

  ButtonStyleState.initial() : this(null, initialStates);

  @override
  ButtonStyleState update(ButtonStyle? newData) {
    return ButtonStyleState(
      ButtonStyle(
        iconAlignment: childStates["iconAlignment"]?.data,
        // textStyle: childStates["textStyle"]?.data,

      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
    "iconAlignment":EnumClass<IconAlignment>(null,IconAlignment.values),
    // "textStyle":TextStyleState.initial()
  };
}
