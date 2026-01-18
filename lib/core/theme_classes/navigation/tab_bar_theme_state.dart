
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';

class TabBarThemeDataState extends ThemeState<TabBarTheme> {
  TabBarThemeDataState(super.data, super.childStates);

  TabBarThemeDataState.initial() : this(null, initialStates);

  @override
  TabBarThemeDataState update(TabBarTheme? newData) {
    return TabBarThemeDataState(
      TabBarTheme(
        dividerColor: childStates["dividerColor"]?.data,
        dividerHeight: childStates["dividerHeight"]?.data,
        indicatorColor: childStates["indicatorColor"]?.data,
        indicatorSize: childStates["indicatorSize"]?.data,
        labelColor: childStates["labelColor"]?.data,
        labelStyle: childStates["labelStyle"]?.data,
        unselectedLabelColor: childStates["unselectedLabelColor"]?.data,
        unselectedLabelStyle: childStates["unselectedLabelStyle"]?.data,
        overlayColor: childStates["overlayColor"]?.data != null ? WidgetStateProperty.all(childStates["overlayColor"]?.data) : null,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "dividerColor": ColorClass(null),
        "dividerHeight": DoubleClass(null),
        "indicatorColor": ColorClass(null),
        "indicatorSize": EnumClass<TabBarIndicatorSize>(null, TabBarIndicatorSize.values),
        "labelColor": ColorClass(null),
        "labelStyle": TextStyleState.initial(),
        "unselectedLabelColor": ColorClass(null),
        "unselectedLabelStyle": TextStyleState.initial(),
        "overlayColor": ColorClass(null),
      };
}
