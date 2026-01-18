import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:flutter/material.dart';

class BottomSheetThemeState extends ThemeState<BottomSheetThemeData> {
  BottomSheetThemeState(super.data, super.childStates);

  BottomSheetThemeState.initial() : this(null, initialStates);

  @override
  BottomSheetThemeState update(BottomSheetThemeData? newData) {
    return BottomSheetThemeState(
      BottomSheetThemeData(
        backgroundColor: childStates["backgroundColor"]?.data,
        elevation: childStates["elevation"]?.data,
        shape: childStates["shape"]?.data,
        clipBehavior: childStates["clipBehavior"]?.data,
        constraints: childStates["constraints"]?.data,
        modalBackgroundColor: childStates["modalBackgroundColor"]?.data,
        modalElevation: childStates["modalElevation"]?.data,
        modalBarrierColor: childStates["modalBarrierColor"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "backgroundColor": ColorClass(null),
        "elevation": DoubleClass(null),
        "shape": ShapeBorderDataState.initial(),
        "modalBackgroundColor": ColorClass(null),
        "modalElevation": DoubleClass(null),
        "modalBarrierColor": ColorClass(null),
      };
}
