import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:flutter/material.dart';


class CheckboxThemeState extends ThemeState<CheckboxTheme> {
  CheckboxThemeState(super.data, super.childStates);

  CheckboxThemeState.initial() : this(null, initialStates);

  @override
  CheckboxThemeState update(CheckboxTheme? newData) {
    return CheckboxThemeState(
      CheckboxTheme(
      child: SizedBox(),
        //     this.mouseCursor,
        //     this.fillColor,
        //     this.checkColor,
        //     this.overlayColor,
        //     this.splashRadius,
        //     this.materialTapTargetSize,
        //     this.visualDensity,
        //     this.shape,
        //     this.side,
        data: CheckboxThemeData(),
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {

  };
}
