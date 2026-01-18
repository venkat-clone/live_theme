import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:flutter/material.dart';

class EdgeInsetsGeometryState extends ThemeState<EdgeInsetsGeometry> {
  EdgeInsetsGeometryState(super.data, super.childStates);

  EdgeInsetsGeometryState.initial() : this(null, initialStates);

  @override
  EdgeInsetsGeometryState update(EdgeInsetsGeometry? newData) {
    return EdgeInsetsGeometryState(
      EdgeInsetsGeometry.only(
        left: childStates["left"]?.data,
        top: childStates["top"]?.data,
        bottom: childStates["bottom"]?.data,
        right: childStates["bottom"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
    "left": DoubleClass(null),
    "top": DoubleClass(null),
    "bottom": DoubleClass(null),
    "right": DoubleClass(null),

  };
}
