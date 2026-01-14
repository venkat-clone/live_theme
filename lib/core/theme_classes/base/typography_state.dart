import 'package:flutter/material.dart';

import 'package:app_demo/core/theme_classes/base_classes/double_class.dart';
import 'package:app_demo/core/theme_classes/base_classes/color_class.dart';
import 'package:flutter/material.dart';
import 'package:app_demo/core/theme_classes/base_classes/DataCalss.dart';
import 'package:app_demo/core/theme_classes/base_classes/enum_class.dart';
import 'package:app_demo/core/theme_classes/base_classes/theme_state.dart';
import 'package:app_demo/core/theme_classes/text_style_state.dart';
import 'package:flutter/material.dart';


class TypographyState extends ThemeState<Typography> {
  TypographyState(super.data, super.childStates);

  TypographyState.initial() : this(null, initialStates);

  @override
  TypographyState update(Typography? newData) {
    return TypographyState(
      Typography(
        black:,
        dense:,
        tall:,
        white:,
        englishLike:,

      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates =>
      {
      };
}

