
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/edge_insets_geometry_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/boolean_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';

class ListTileThemeDataState extends ThemeState<ListTileThemeData> {
  ListTileThemeDataState(super.data, super.childStates);

  ListTileThemeDataState.initial() : this(null, initialStates);

  @override
  ListTileThemeDataState update(ListTileThemeData? newData) {
    return ListTileThemeDataState(
      ListTileThemeData(
        dense: childStates["dense"]?.data,
        shape: childStates["shape"]?.data,
        style: childStates["style"]?.data,
        selectedColor: childStates["selectedColor"]?.data,
        iconColor: childStates["iconColor"]?.data,
        textColor: childStates["textColor"]?.data,
        contentPadding: childStates["contentPadding"]?.data,
        tileColor: childStates["tileColor"]?.data,
        selectedTileColor: childStates["selectedTileColor"]?.data,
        horizontalTitleGap: childStates["horizontalTitleGap"]?.data,
        minVerticalPadding: childStates["minVerticalPadding"]?.data,
        minLeadingWidth: childStates["minLeadingWidth"]?.data,
        enableFeedback: childStates["enableFeedback"]?.data,
        titleTextStyle: childStates["titleTextStyle"]?.data,
        subtitleTextStyle: childStates["subtitleTextStyle"]?.data,
        leadingAndTrailingTextStyle: childStates["leadingAndTrailingTextStyle"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "dense": BooleanClass(null),
        "shape": ShapeBorderDataState.initial(),
        "style": EnumClass<ListTileStyle>(null, ListTileStyle.values),
        "selectedColor": ColorClass(null),
        "iconColor": ColorClass(null),
        "textColor": ColorClass(null),
        "contentPadding": EdgeInsetsGeometryState.initial(),
        "tileColor": ColorClass(null),
        "selectedTileColor": ColorClass(null),
        "horizontalTitleGap": DoubleClass(null),
        "minVerticalPadding": DoubleClass(null),
        "minLeadingWidth": DoubleClass(null),
        "enableFeedback": BooleanClass(null),
        "titleTextStyle": TextStyleState.initial(),
        "subtitleTextStyle": TextStyleState.initial(),
        "leadingAndTrailingTextStyle": TextStyleState.initial(),
      };
}
