
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/icon_theme_state.dart';

class NavigationDrawerThemeDataState extends ThemeState<NavigationDrawerThemeData> {
  NavigationDrawerThemeDataState(super.data, super.childStates);

  NavigationDrawerThemeDataState.initial() : this(null, initialStates);

  @override
  NavigationDrawerThemeDataState update(NavigationDrawerThemeData? newData) {
    return NavigationDrawerThemeDataState(
      NavigationDrawerThemeData(
        tileHeight: childStates["tileHeight"]?.data,
        backgroundColor: childStates["backgroundColor"]?.data,
        elevation: childStates["elevation"]?.data,
        shadowColor: childStates["shadowColor"]?.data,
        surfaceTintColor: childStates["surfaceTintColor"]?.data,
        indicatorColor: childStates["indicatorColor"]?.data,
        indicatorShape: childStates["indicatorShape"]?.data,
        labelTextStyle: childStates["labelTextStyle"]?.data != null ? WidgetStateProperty.all(childStates["labelTextStyle"]?.data) : null,
        iconTheme: childStates["iconTheme"]?.data != null ? WidgetStateProperty.all(childStates["iconTheme"]?.data) : null,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "tileHeight": DoubleClass(null),
        "backgroundColor": ColorClass(null),
        "elevation": DoubleClass(null),
        "shadowColor": ColorClass(null),
        "surfaceTintColor": ColorClass(null),
        "indicatorColor": ColorClass(null),
        "indicatorShape": ShapeBorderDataState.initial(),
        "labelTextStyle": TextStyleState.initial(),
        "iconTheme": IconThemeDataState.initial(),
      };
}
