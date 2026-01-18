
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';

class SearchBarThemeDataState extends ThemeState<SearchBarThemeData> {
  SearchBarThemeDataState(super.data, super.childStates);

  SearchBarThemeDataState.initial() : this(null, initialStates);

  @override
  SearchBarThemeDataState update(SearchBarThemeData? newData) {
    return SearchBarThemeDataState(
      SearchBarThemeData(
        elevation: childStates["elevation"]?.data != null ? WidgetStateProperty.all(childStates["elevation"]?.data) : null,
        backgroundColor: childStates["backgroundColor"]?.data != null ? WidgetStateProperty.all(childStates["backgroundColor"]?.data) : null,
        shadowColor: childStates["shadowColor"]?.data != null ? WidgetStateProperty.all(childStates["shadowColor"]?.data) : null,
        surfaceTintColor: childStates["surfaceTintColor"]?.data != null ? WidgetStateProperty.all(childStates["surfaceTintColor"]?.data) : null,
        overlayColor: childStates["overlayColor"]?.data != null ? WidgetStateProperty.all(childStates["overlayColor"]?.data) : null,
        shape: childStates["shape"]?.data != null ? WidgetStateProperty.all(childStates["shape"]?.data) : null,
        textStyle: childStates["textStyle"]?.data != null ? WidgetStateProperty.all(childStates["textStyle"]?.data) : null,
        hintStyle: childStates["hintStyle"]?.data != null ? WidgetStateProperty.all(childStates["hintStyle"]?.data) : null,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "elevation": DoubleClass(null),
        "backgroundColor": ColorClass(null),
        "shadowColor": ColorClass(null),
        "surfaceTintColor": ColorClass(null),
        "overlayColor": ColorClass(null),
        "shape": ShapeBorderDataState.initial(),
        "textStyle": TextStyleState.initial(),
        "hintStyle": TextStyleState.initial(),
      };
}
