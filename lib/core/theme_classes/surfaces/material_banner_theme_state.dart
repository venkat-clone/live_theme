import 'package:app_demo/core/theme_classes/base_classes/double_class.dart';
import 'package:app_demo/core/theme_classes/base_classes/color_class.dart';
import 'package:flutter/material.dart';
import 'package:app_demo/core/theme_classes/base_classes/DataCalss.dart';
import 'package:app_demo/core/theme_classes/base_classes/enum_class.dart';
import 'package:app_demo/core/theme_classes/base_classes/theme_state.dart';
import 'package:app_demo/core/theme_classes/text_style_state.dart';
import 'package:flutter/material.dart';


class MaterialBannerThemeState extends ThemeState<MaterialBannerTheme> {
  MaterialBannerThemeState(super.data, super.childStates);

  MaterialBannerThemeState.initial() : this(null, initialStates);

  @override
  MaterialBannerThemeState update(MaterialBannerTheme? newData) {
    return MaterialBannerThemeState(
      MaterialBannerTheme(
       child: SizedBox(),
        data: MaterialBannerThemeData(

        ),
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {

  };
}
