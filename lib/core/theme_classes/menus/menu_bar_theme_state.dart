
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/menus/menu_style_state.dart';

class MenuBarThemeDataState extends ThemeState<MenuBarThemeData> {
  MenuBarThemeDataState(super.data, super.childStates);

  MenuBarThemeDataState.initial() : this(null, initialStates);

  @override
  MenuBarThemeDataState update(MenuBarThemeData? newData) {
    return MenuBarThemeDataState(
      MenuBarThemeData(
        style: childStates["style"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "style": MenuStyleState.initial(),
      };
}
