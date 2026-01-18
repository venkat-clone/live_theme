
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/menus/menu_style_state.dart';

class MenuThemeDataState extends ThemeState<MenuThemeData> {
  MenuThemeDataState(super.data, super.childStates);

  MenuThemeDataState.initial() : this(null, initialStates);

  @override
  MenuThemeDataState update(MenuThemeData? newData) {
    return MenuThemeDataState(
      MenuThemeData(
        style: childStates["style"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "style": MenuStyleState.initial(),
      };
}
