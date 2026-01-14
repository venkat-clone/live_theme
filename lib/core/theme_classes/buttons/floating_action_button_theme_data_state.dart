import 'package:app_demo/core/theme_classes/base_classes/theme_state.dart';
import 'package:flutter/material.dart';

import '../base_classes/DataCalss.dart';
import '../base_classes/color_class.dart';
import '../base_classes/double_class.dart';
import '../text_style_state.dart';

class FloatingActionButtonThemeDataState extends ThemeState<FloatingActionButtonThemeData> {
  FloatingActionButtonThemeDataState(super.data, super.childStates);

  FloatingActionButtonThemeDataState.initial() : this(null, initialStates);
  //     this.foregroundColor,
  //     this.backgroundColor,
  //     this.focusColor,
  //     this.hoverColor,
  //     this.splashColor,
  //     this.elevation,
  //     this.focusElevation,
  //     this.hoverElevation,
  //     this.disabledElevation,
  //     this.highlightElevation,
  //     this.shape,
  //     this.enableFeedback,
  //     this.iconSize,
  //     this.sizeConstraints,
  //     this.smallSizeConstraints,
  //     this.largeSizeConstraints,
  //     this.extendedSizeConstraints,
  //     this.extendedIconLabelSpacing,
  //     this.extendedPadding,
  //     this.extendedTextStyle,
  //     this.mouseCursor,
  @override
  FloatingActionButtonThemeDataState update(FloatingActionButtonThemeData? newData) {
    return FloatingActionButtonThemeDataState(
      FloatingActionButtonThemeData(

      
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
       
      };
}
