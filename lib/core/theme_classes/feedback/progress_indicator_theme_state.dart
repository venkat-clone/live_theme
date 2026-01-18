
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';

class ProgressIndicatorThemeDataState extends ThemeState<ProgressIndicatorThemeData> {
  ProgressIndicatorThemeDataState(super.data, super.childStates);

  ProgressIndicatorThemeDataState.initial() : this(null, initialStates);

  @override
  ProgressIndicatorThemeDataState update(ProgressIndicatorThemeData? newData) {
    return ProgressIndicatorThemeDataState(
      ProgressIndicatorThemeData(
        color: childStates["color"]?.data,
        linearTrackColor: childStates["linearTrackColor"]?.data,
        circularTrackColor: childStates["circularTrackColor"]?.data,
        refreshBackgroundColor: childStates["refreshBackgroundColor"]?.data,
        linearMinHeight: childStates["linearMinHeight"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "color": ColorClass(null),
        "linearTrackColor": ColorClass(null),
        "circularTrackColor": ColorClass(null),
        "refreshBackgroundColor": ColorClass(null),
        "linearMinHeight": DoubleClass(null),
      };
}
