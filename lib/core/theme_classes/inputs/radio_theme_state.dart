
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';

class RadioThemeDataState extends ThemeState<RadioThemeData> {
  RadioThemeDataState(super.data, super.childStates);

  RadioThemeDataState.initial() : this(null, initialStates);

  @override
  RadioThemeDataState update(RadioThemeData? newData) {
    return RadioThemeDataState(
      RadioThemeData(
        fillColor: childStates["fillColor"]?.data != null ? WidgetStateProperty.all(childStates["fillColor"]?.data) : null,
        overlayColor: childStates["overlayColor"]?.data != null ? WidgetStateProperty.all(childStates["overlayColor"]?.data) : null,
        splashRadius: childStates["splashRadius"]?.data,
        materialTapTargetSize: childStates["materialTapTargetSize"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "fillColor": ColorClass(null),
        "overlayColor": ColorClass(null),
        "splashRadius": DoubleClass(null),
        "materialTapTargetSize": EnumClass<MaterialTapTargetSize>(null, MaterialTapTargetSize.values),
      };
}
