
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:live_theme/core/theme_classes/inputs/input_decoration_theme_state.dart';

class TimePickerThemeDataState extends ThemeState<TimePickerThemeData> {
  TimePickerThemeDataState(super.data, super.childStates);

  TimePickerThemeDataState.initial() : this(null, initialStates);

  @override
  TimePickerThemeDataState update(TimePickerThemeData? newData) {
    return TimePickerThemeDataState(
      TimePickerThemeData(
        backgroundColor: childStates["backgroundColor"]?.data,
        hourMinuteTextColor: childStates["hourMinuteTextColor"]?.data,
        hourMinuteColor: childStates["hourMinuteColor"]?.data,
        dayPeriodTextColor: childStates["dayPeriodTextColor"]?.data,
        dayPeriodColor: childStates["dayPeriodColor"]?.data,
        dialHandColor: childStates["dialHandColor"]?.data,
        dialBackgroundColor: childStates["dialBackgroundColor"]?.data,
        dialTextColor: childStates["dialTextColor"]?.data,
        entryModeIconColor: childStates["entryModeIconColor"]?.data,
        shape: childStates["shape"]?.data,
        hourMinuteTextStyle: childStates["hourMinuteTextStyle"]?.data,
        dayPeriodTextStyle: childStates["dayPeriodTextStyle"]?.data,
        helpTextStyle: childStates["helpTextStyle"]?.data,
        inputDecorationTheme: childStates["inputDecorationTheme"]?.data,
        elevation: childStates["elevation"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "backgroundColor": ColorClass(null),
        "hourMinuteTextColor": ColorClass(null),
        "hourMinuteColor": ColorClass(null),
        "dayPeriodTextColor": ColorClass(null),
        "dayPeriodColor": ColorClass(null),
        "dialHandColor": ColorClass(null),
        "dialBackgroundColor": ColorClass(null),
        "dialTextColor": ColorClass(null),
        "entryModeIconColor": ColorClass(null),
        "shape": ShapeBorderDataState.initial(),
        "hourMinuteTextStyle": TextStyleState.initial(),
        "dayPeriodTextStyle": TextStyleState.initial(),
        "helpTextStyle": TextStyleState.initial(),
        "inputDecorationTheme": InputDecorationThemeState.initial(),
        "elevation": DoubleClass(null),
      };
}
