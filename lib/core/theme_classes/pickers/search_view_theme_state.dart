
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:live_theme/core/theme_classes/inputs/input_decoration_theme_state.dart';

class SearchViewThemeDataState extends ThemeState<SearchViewThemeData> {
  SearchViewThemeDataState(super.data, super.childStates);

  SearchViewThemeDataState.initial() : this(null, initialStates);

  @override
  SearchViewThemeDataState update(SearchViewThemeData? newData) {
    return SearchViewThemeDataState(
      SearchViewThemeData(
        backgroundColor: childStates["backgroundColor"]?.data,
        elevation: childStates["elevation"]?.data,
        surfaceTintColor: childStates["surfaceTintColor"]?.data,
        shape: childStates["shape"]?.data,
        headerTextStyle: childStates["headerTextStyle"]?.data,
        headerHintStyle: childStates["headerHintStyle"]?.data,
        dividerColor: childStates["dividerColor"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "backgroundColor": ColorClass(null),
        "elevation": DoubleClass(null),
        "surfaceTintColor": ColorClass(null),
        "shape": ShapeBorderDataState.initial(),
        "headerTextStyle": TextStyleState.initial(),
        "headerHintStyle": TextStyleState.initial(),
        "dividerColor": ColorClass(null),
      };
}
