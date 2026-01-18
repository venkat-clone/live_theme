
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';

class SliderThemeDataState extends ThemeState<SliderThemeData> {
  SliderThemeDataState(super.data, super.childStates);

  SliderThemeDataState.initial() : this(null, initialStates);

  @override
  SliderThemeDataState update(SliderThemeData? newData) {
    return SliderThemeDataState(
      SliderThemeData(
        trackHeight: childStates["trackHeight"]?.data,
        activeTrackColor: childStates["activeTrackColor"]?.data,
        inactiveTrackColor: childStates["inactiveTrackColor"]?.data,
        secondaryActiveTrackColor: childStates["secondaryActiveTrackColor"]?.data,
        disabledActiveTrackColor: childStates["disabledActiveTrackColor"]?.data,
        disabledInactiveTrackColor: childStates["disabledInactiveTrackColor"]?.data,
        disabledSecondaryActiveTrackColor: childStates["disabledSecondaryActiveTrackColor"]?.data,
        activeTickMarkColor: childStates["activeTickMarkColor"]?.data,
        inactiveTickMarkColor: childStates["inactiveTickMarkColor"]?.data,
        disabledActiveTickMarkColor: childStates["disabledActiveTickMarkColor"]?.data,
        disabledInactiveTickMarkColor: childStates["disabledInactiveTickMarkColor"]?.data,
        thumbColor: childStates["thumbColor"]?.data,
        disabledThumbColor: childStates["disabledThumbColor"]?.data,
        overlayColor: childStates["overlayColor"]?.data,
        valueIndicatorColor: childStates["valueIndicatorColor"]?.data,
        valueIndicatorTextStyle: childStates["valueIndicatorTextStyle"]?.data,
        showValueIndicator: childStates["showValueIndicator"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "trackHeight": DoubleClass(null),
        "activeTrackColor": ColorClass(null),
        "inactiveTrackColor": ColorClass(null),
        "secondaryActiveTrackColor": ColorClass(null),
        "disabledActiveTrackColor": ColorClass(null),
        "disabledInactiveTrackColor": ColorClass(null),
        "disabledSecondaryActiveTrackColor": ColorClass(null),
        "activeTickMarkColor": ColorClass(null),
        "inactiveTickMarkColor": ColorClass(null),
        "disabledActiveTickMarkColor": ColorClass(null),
        "disabledInactiveTickMarkColor": ColorClass(null),
        "thumbColor": ColorClass(null),
        "disabledThumbColor": ColorClass(null),
        "overlayColor": ColorClass(null),
        "valueIndicatorColor": ColorClass(null),
        "valueIndicatorTextStyle": TextStyleState.initial(),
        "showValueIndicator": EnumClass<ShowValueIndicator>(null, ShowValueIndicator.values),
      };
}
