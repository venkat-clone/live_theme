import 'package:app_demo/core/theme_classes/base_classes/double_class.dart';
import 'package:app_demo/core/theme_classes/base_classes/color_class.dart';
import 'package:flutter/material.dart';
import 'package:app_demo/core/theme_classes/base_classes/DataCalss.dart';
import 'package:app_demo/core/theme_classes/base_classes/enum_class.dart';
import 'package:app_demo/core/theme_classes/base_classes/theme_state.dart';
import 'package:app_demo/core/theme_classes/text_style_state.dart';
import 'package:flutter/material.dart';


class BottomSheetThemeDataState extends ThemeState<BottomSheetThemeData> {
  BottomSheetThemeDataState(super.data, super.childStates);

  BottomSheetThemeDataState.initial() : this(null, initialStates);

  @override
  BottomSheetThemeDataState update(BottomSheetThemeData? newData) {
    return BottomSheetThemeDataState(
      //     this.backgroundColor,
      //     this.surfaceTintColor,
      //     this.elevation,
      //     this.modalBackgroundColor,
      //     this.modalBarrierColor,
      //     this.shadowColor,
      //     this.modalElevation,
      //     this.shape,
      //     this.showDragHandle,
      //     this.dragHandleColor,
      //     this.dragHandleSize,
      //     this.clipBehavior,
      //     this.constraints,
      BottomSheetThemeData(

      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {

  };
}
