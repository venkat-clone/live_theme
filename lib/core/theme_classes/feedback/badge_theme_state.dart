import 'package:app_demo/core/theme_classes/base_classes/double_class.dart';
import 'package:app_demo/core/theme_classes/base_classes/color_class.dart';
import 'package:flutter/material.dart';
import 'package:app_demo/core/theme_classes/base_classes/DataCalss.dart';
import 'package:app_demo/core/theme_classes/base_classes/enum_class.dart';
import 'package:app_demo/core/theme_classes/base_classes/theme_state.dart';
import 'package:app_demo/core/theme_classes/text_style_state.dart';
import 'package:flutter/material.dart';

class BadgeThemeState extends ThemeState<BadgeTheme> {
  BadgeThemeState(super.data, super.childStates);

  BadgeThemeState.initial() : this(null, initialStates);

  @override
  BadgeThemeState update(BadgeTheme? newData) {
    return BadgeThemeState(
      BadgeTheme(
        data: BadgeThemeData(alignment: childStates["alignment"]?.data),
        child: SizedBox(),
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
    "alignment": EnumClassExtenction.alignment,
  };
}
