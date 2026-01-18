import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';

class ShapeBorderDataState extends ThemeState<ShapeBorder> {
  ShapeBorderDataState(super.data, super.childStates);

  ShapeBorderDataState.initial() : this(null, initialStates);

  @override
  ShapeBorderDataState update(ShapeBorder? newData) {
    // Implementing RoundedRectangleBorder as the default ShapeBorder representation
    return ShapeBorderDataState(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(childStates["borderRadius"]?.data ?? 0.0),
        side: childStates["side"]?.data ?? BorderSide.none,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "borderRadius": DoubleClass(null),
        "side": BorderSideState.initial(),
      };
}

class BorderSideState extends ThemeState<BorderSide> {
  BorderSideState(super.data, super.childStates);

  BorderSideState.initial() : this(null, initialStates);

  @override
  BorderSideState update(BorderSide? newData) {
    return BorderSideState(
      BorderSide(
        color: childStates["color"]?.data ?? const Color(0xFF000000),
        width: childStates["width"]?.data ?? 1.0,
        style: childStates["style"]?.data ?? BorderStyle.solid,
        strokeAlign: childStates["strokeAlign"]?.data ?? BorderSide.strokeAlignInside,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "color": ColorClass(null),
        "width": DoubleClass(null),
        "style": EnumClass<BorderStyle>(null, BorderStyle.values),
        "strokeAlign": DoubleClass(null),
      };
}
