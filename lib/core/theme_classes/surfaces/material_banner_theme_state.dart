import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:flutter/material.dart';

class MaterialBannerThemeState extends ThemeState<MaterialBannerThemeData> {
  MaterialBannerThemeState(super.data, super.childStates);

  MaterialBannerThemeState.initial() : this(null, initialStates);

  @override
  MaterialBannerThemeState update(MaterialBannerThemeData? newData) {
    return MaterialBannerThemeState(
      MaterialBannerThemeData(
        backgroundColor: childStates["backgroundColor"]?.data,
        contentTextStyle: childStates["contentTextStyle"]?.data,
        elevation: childStates["elevation"]?.data,
        shadowColor: childStates["shadowColor"]?.data,
        surfaceTintColor: childStates["surfaceTintColor"]?.data,
        padding: childStates["padding"]?.data,
        leadingPadding: childStates["leadingPadding"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "backgroundColor": ColorClass(null),
        "contentTextStyle": TextStyleState.initial(),
        "elevation": DoubleClass(null),
        "shadowColor": ColorClass(null),
        "surfaceTintColor": ColorClass(null),
        "padding": DoubleClass(null),
        "leadingPadding": DoubleClass(null),
      };
}
