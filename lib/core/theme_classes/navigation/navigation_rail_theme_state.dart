
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/icon_theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/boolean_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';

class NavigationRailThemeDataState extends ThemeState<NavigationRailThemeData> {
  NavigationRailThemeDataState(super.data, super.childStates);

  NavigationRailThemeDataState.initial() : this(null, initialStates);

  @override
  NavigationRailThemeDataState update(NavigationRailThemeData? newData) {
    return NavigationRailThemeDataState(
      NavigationRailThemeData(
        backgroundColor: childStates["backgroundColor"]?.data,
        elevation: childStates["elevation"]?.data,
        unselectedLabelTextStyle: childStates["unselectedLabelTextStyle"]?.data,
        selectedLabelTextStyle: childStates["selectedLabelTextStyle"]?.data,
        unselectedIconTheme: childStates["unselectedIconTheme"]?.data,
        selectedIconTheme: childStates["selectedIconTheme"]?.data,
        groupAlignment: childStates["groupAlignment"]?.data,
        labelType: childStates["labelType"]?.data,
        useIndicator: childStates["useIndicator"]?.data,
        indicatorColor: childStates["indicatorColor"]?.data,
        indicatorShape: childStates["indicatorShape"]?.data,
        minWidth: childStates["minWidth"]?.data,
        minExtendedWidth: childStates["minExtendedWidth"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "backgroundColor": ColorClass(null),
        "elevation": DoubleClass(null),
        "unselectedLabelTextStyle": TextStyleState.initial(),
        "selectedLabelTextStyle": TextStyleState.initial(),
        "unselectedIconTheme": IconThemeDataState.initial(),
        "selectedIconTheme": IconThemeDataState.initial(),
        "groupAlignment": DoubleClass(null),
        "labelType": EnumClass<NavigationRailLabelType>(null, NavigationRailLabelType.values),
        "useIndicator": BooleanClass(null),
        "indicatorColor": ColorClass(null),
        "indicatorShape": ShapeBorderDataState.initial(),
        "minWidth": DoubleClass(null),
        "minExtendedWidth": DoubleClass(null),
      };
}
