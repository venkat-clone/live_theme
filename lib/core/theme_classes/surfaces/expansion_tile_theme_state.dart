
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/edge_insets_geometry_state.dart';

class ExpansionTileThemeDataState extends ThemeState<ExpansionTileThemeData> {
  ExpansionTileThemeDataState(super.data, super.childStates);

  ExpansionTileThemeDataState.initial() : this(null, initialStates);

  @override
  ExpansionTileThemeDataState update(ExpansionTileThemeData? newData) {
    return ExpansionTileThemeDataState(
      ExpansionTileThemeData(
        backgroundColor: childStates["backgroundColor"]?.data,
        collapsedBackgroundColor: childStates["collapsedBackgroundColor"]?.data,
        tilePadding: childStates["tilePadding"]?.data,
        childrenPadding: childStates["childrenPadding"]?.data,
        iconColor: childStates["iconColor"]?.data,
        collapsedIconColor: childStates["collapsedIconColor"]?.data,
        textColor: childStates["textColor"]?.data,
        collapsedTextColor: childStates["collapsedTextColor"]?.data,
        shape: childStates["shape"]?.data,
        collapsedShape: childStates["collapsedShape"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "backgroundColor": ColorClass(null),
        "collapsedBackgroundColor": ColorClass(null),
        "tilePadding": EdgeInsetsGeometryState.initial(),
        "childrenPadding": EdgeInsetsGeometryState.initial(),
        "iconColor": ColorClass(null),
        "collapsedIconColor": ColorClass(null),
        "textColor": ColorClass(null),
        "collapsedTextColor": ColorClass(null),
        "shape": ShapeBorderDataState.initial(),
        "collapsedShape": ShapeBorderDataState.initial(),
      };
}
