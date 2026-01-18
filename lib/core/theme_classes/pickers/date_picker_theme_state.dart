import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/shape_border_data_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';

class DatePickerThemeDataState extends ThemeState<DatePickerThemeData> {
  DatePickerThemeDataState(super.data, super.childStates);

  DatePickerThemeDataState.initial() : this(null, initialStates);

  @override
  DatePickerThemeDataState update(DatePickerThemeData? newData) {
    return DatePickerThemeDataState(
      DatePickerThemeData(
        backgroundColor: childStates["backgroundColor"]?.data,
        elevation: childStates["elevation"]?.data,
        shadowColor: childStates["shadowColor"]?.data,
        surfaceTintColor: childStates["surfaceTintColor"]?.data,
        shape: childStates["shape"]?.data,
        headerBackgroundColor: childStates["headerBackgroundColor"]?.data,
        headerForegroundColor: childStates["headerForegroundColor"]?.data,
        headerHeadlineStyle: childStates["headerHeadlineStyle"]?.data,
        headerHelpStyle: childStates["headerHelpStyle"]?.data,
        weekdayStyle: childStates["weekdayStyle"]?.data,
        dayStyle: childStates["dayStyle"]?.data,
        yearStyle: childStates["yearStyle"]?.data,
        rangePickerHeaderHeadlineStyle: childStates["rangePickerHeaderHeadlineStyle"]?.data,
        rangePickerHeaderHelpStyle: childStates["rangePickerHeaderHelpStyle"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "backgroundColor": ColorClass(null),
        "elevation": DoubleClass(null),
        "shadowColor": ColorClass(null),
        "surfaceTintColor": ColorClass(null),
        "shape": ShapeBorderDataState.initial(),
        "headerBackgroundColor": ColorClass(null),
        "headerForegroundColor": ColorClass(null),
        "headerHeadlineStyle": TextStyleState.initial(),
        "headerHelpStyle": TextStyleState.initial(),
        "weekdayStyle": TextStyleState.initial(),
        "dayStyle": TextStyleState.initial(),
        "yearStyle": TextStyleState.initial(),
        "rangePickerHeaderHeadlineStyle": TextStyleState.initial(),
        "rangePickerHeaderHelpStyle": TextStyleState.initial(),
      };
}
