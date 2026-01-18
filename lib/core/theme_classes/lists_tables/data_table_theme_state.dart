
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';
import 'package:flutter/material.dart';


class DataTableThemeState extends ThemeState<DataTableTheme> {
  DataTableThemeState(super.data, super.childStates);

  DataTableThemeState.initial() : this(null, initialStates);

  @override
  DataTableThemeState update(DataTableTheme? newData) {
    return DataTableThemeState(
      DataTableTheme(
      //       this.dataTextStyle,
        //     this.headingRowColor,
        //     this.headingRowHeight,
        //     this.headingTextStyle,
        //     this.horizontalMargin,
        //     this.columnSpacing,
        //     this.dividerThickness,
        //     this.checkboxHorizontalMargin,
        //     this.headingCellCursor,
        //     this.dataRowCursor,
        //     this.headingRowAlignment,
      data: DataTableThemeData(
        //     this.color,
        //     this.image,
        //     this.border,
        //     this.borderRadius,
        //     this.boxShadow,
        //     this.gradient,
        //     this.backgroundBlendMode,
        //     this.shape = BoxShape.rectangle,
        decoration: BoxDecoration(

        )
      ), child: SizedBox(),
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {

  };
}
