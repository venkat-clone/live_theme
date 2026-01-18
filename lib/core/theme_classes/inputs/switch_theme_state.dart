
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';

class SwitchThemeDataState extends ThemeState<SwitchThemeData> {
  SwitchThemeDataState(super.data, super.childStates);

  SwitchThemeDataState.initial() : this(null, initialStates);

  @override
  SwitchThemeDataState update(SwitchThemeData? newData) {
    // Note: thumbIcon, trackOutlineColor, trackOutlineWidth might not be available in all Flutter versions or require helper
    // Assuming standard latest/stable Flutter
    return SwitchThemeDataState(
      SwitchThemeData(
        thumbColor: childStates["thumbColor"]?.data != null ? WidgetStateProperty.all(childStates["thumbColor"]?.data) : null,
        trackColor: childStates["trackColor"]?.data != null ? WidgetStateProperty.all(childStates["trackColor"]?.data) : null,
        trackOutlineColor: childStates["trackOutlineColor"]?.data != null ? WidgetStateProperty.all(childStates["trackOutlineColor"]?.data) : null,
        trackOutlineWidth: childStates["trackOutlineWidth"]?.data != null ? WidgetStateProperty.all(childStates["trackOutlineWidth"]?.data) : null,
        overlayColor: childStates["overlayColor"]?.data != null ? WidgetStateProperty.all(childStates["overlayColor"]?.data) : null,
        splashRadius: childStates["splashRadius"]?.data,
        materialTapTargetSize: childStates["materialTapTargetSize"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "thumbColor": ColorClass(null),
        "trackColor": ColorClass(null),
        "trackOutlineColor": ColorClass(null),
        "trackOutlineWidth": DoubleClass(null),
        "overlayColor": ColorClass(null),
        "splashRadius": DoubleClass(null),
        "materialTapTargetSize": EnumClass<MaterialTapTargetSize>(null, MaterialTapTargetSize.values),
      };
}
