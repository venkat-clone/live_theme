import 'package:live_theme/core/theme_classes/base_classes/boolean_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/icon_theme_state.dart';
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';

class BottomNavigationBarThemeState
    extends ThemeState<BottomNavigationBarThemeData> {
  BottomNavigationBarThemeState(super.data, super.childStates);

  BottomNavigationBarThemeState.initial() : this(null, initialStates);

  @override
  BottomNavigationBarThemeState update(BottomNavigationBarThemeData? newData) {
    return BottomNavigationBarThemeState(
      BottomNavigationBarThemeData(
        enableFeedback: childStates["enableFeedback"]?.data,
        showSelectedLabels: childStates["showSelectedLabels"]?.data,
        showUnselectedLabels: childStates["showUnselectedLabels"]?.data,
        unselectedIconTheme: childStates["unselectedIconTheme"]?.data,
        selectedIconTheme: childStates["selectedIconTheme"]?.data,
        backgroundColor: childStates["backgroundColor"]?.data,
        elevation: childStates["elevation"]?.data,
        selectedItemColor: childStates["selectedItemColor"]?.data,
        unselectedItemColor: childStates["unselectedItemColor"]?.data,
        selectedLabelStyle: childStates["selectedLabelStyle"]?.data,
        unselectedLabelStyle: childStates["unselectedLabelStyle"]?.data,
        type: childStates["type"]?.data,
        landscapeLayout: childStates["landscapeLayout"]?.data,
        mouseCursor: childStates["mouseCursor"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "backgroundColor": ColorClass(null),
        "elevation": DoubleClass(null),
        "selectedItemColor": ColorClass(null),
        "unselectedItemColor": ColorClass(null),
        "selectedLabelStyle": TextStyleState.initial(),
        "unselectedLabelStyle": TextStyleState.initial(),
        "selectedIconTheme": IconThemeDataState.initial(),
        "unselectedIconTheme": IconThemeDataState.initial(),
        "enableFeedback": BooleanClass(null),
        "showSelectedLabels": BooleanClass(null),
        "showUnselectedLabels": BooleanClass(null),
        "type": EnumClass<BottomNavigationBarType>(
            null, BottomNavigationBarType.values),
        "landscapeLayout": EnumClass<BottomNavigationBarLandscapeLayout>(
            null, BottomNavigationBarLandscapeLayout.values),
        "selectedLabelTextStyle": TextStyleState.initial(),
        "unselectedLabelTextStyle": TextStyleState.initial(),
      };
}
