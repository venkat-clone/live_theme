import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:flutter/material.dart';

class TextStyleState extends ThemeState<TextStyle> {
  TextStyleState(super.data, super.childStates);

  static TextStyleState initial() => TextStyleState(null, initialChildStates);


  @override
  TextStyleState update(TextStyle? newData) {
    return TextStyleState(
      TextStyle(
        color: childStates["color"]?.data,
        textBaseline: childStates["textBaseline"]?.data,
        backgroundColor: childStates["backgroundColor"]?.data,
        fontSize: childStates["fontSize"]?.data,
        fontWeight: childStates["fontWeight"]?.data,
        fontStyle: childStates["fontStyle"]?.data,
        letterSpacing: childStates["letterSpacing"]?.data,
        wordSpacing: childStates["wordSpacing"]?.data,
        decoration: childStates["decoration"]?.data,
        decorationColor: childStates["decorationColor"]?.data,
        decorationThickness: childStates["decorationThickness"]?.data,
        decorationStyle: childStates["decorationStyle"]?.data,
        // fontFamily: childStates["fontFamily"]?.data,
        // fontFamilyFallback: childStates["fontFamilyFallback"]?.data,
        height: childStates["height"]?.data,

        // shadows: childStates["shadows"]?.data,
        overflow: childStates["overflow"]?.data,

      ),
      childStates,
    );
  }



  static Map<String, DataClass> initialChildStates = {
    "color": ColorClass(null),
    "backgroundColor": ColorClass(null),
    "fontSize": DoubleClass(null),
    "fontWeight": EnumClass<FontWeight>(null, FontWeight.values),
    "textBaseline":EnumClass<TextBaseline>(null,TextBaseline.values),
    "decoration": EnumClass<TextDecoration>(null, [
      TextDecoration.none,
      TextDecoration.underline,
      TextDecoration.overline,
      TextDecoration.lineThrough,
    ]),
    "fontStyle":EnumClass<FontStyle>(null,FontStyle.values),
    "letterSpacing": DoubleClass(null),
    "decorationStyle": EnumClass<TextDecorationStyle>(null,TextDecorationStyle.values),
    "overflow": EnumClass<TextOverflow>(null,TextOverflow.values),
    "wordSpacing": DoubleClass(null),
    "height": DoubleClass(null),
    "decorationColor": ColorClass(null),
    "decorationThickness": DoubleClass(null),
  };
}
