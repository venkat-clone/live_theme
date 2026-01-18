import 'package:live_theme/core/theme_classes/base_classes/double_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/text_style_state.dart';

class ColorSchemeState extends ThemeState<ColorScheme> {
  ColorSchemeState(super.data, super.childStates);

  ColorSchemeState.initial() : this(null, initialStates);

  @override
  ColorSchemeState update(ColorScheme? newData) {
    return ColorSchemeState(
      ColorScheme(
        brightness: childStates["brightness"]?.data ?? Brightness.light,
        primary: childStates["primary"]?.data ?? Colors.blue,
        onPrimary: childStates["onPrimary"]?.data ?? Colors.white,
        primaryContainer: childStates["primaryContainer"]?.data,
        onPrimaryContainer: childStates["onPrimaryContainer"]?.data,
        primaryFixed: childStates["primaryFixed"]?.data,
        primaryFixedDim: childStates["primaryFixedDim"]?.data,
        onPrimaryFixed: childStates["onPrimaryFixed"]?.data,
        onPrimaryFixedVariant: childStates["onPrimaryFixedVariant"]?.data,
        secondary: childStates["secondary"]?.data ?? Colors.blueAccent,
        onSecondary: childStates["onSecondary"]?.data ?? Colors.white,
        secondaryContainer: childStates["secondaryContainer"]?.data,
        onSecondaryContainer: childStates["onSecondaryContainer"]?.data,
        secondaryFixed: childStates["secondaryFixed"]?.data,
        secondaryFixedDim: childStates["secondaryFixedDim"]?.data,
        onSecondaryFixed: childStates["onSecondaryFixed"]?.data,
        onSecondaryFixedVariant: childStates["onSecondaryFixedVariant"]?.data,
        tertiary: childStates["tertiary"]?.data,
        onTertiary: childStates["onTertiary"]?.data,
        tertiaryContainer: childStates["tertiaryContainer"]?.data,
        onTertiaryContainer: childStates["onTertiaryContainer"]?.data,
        tertiaryFixed: childStates["tertiaryFixed"]?.data,
        tertiaryFixedDim: childStates["tertiaryFixedDim"]?.data,
        onTertiaryFixed: childStates["onTertiaryFixed"]?.data,
        onTertiaryFixedVariant: childStates["onTertiaryFixedVariant"]?.data,
        error: childStates["error"]?.data ?? Colors.red,
        onError: childStates["onError"]?.data ?? Colors.white,
        errorContainer: childStates["errorContainer"]?.data,
        onErrorContainer: childStates["onErrorContainer"]?.data,
        surface: childStates["surface"]?.data ?? Colors.white,
        onSurface: childStates["onSurface"]?.data ?? Colors.black,
        surfaceDim: childStates["surfaceDim"]?.data,
        surfaceBright: childStates["surfaceBright"]?.data,
        surfaceContainerLowest: childStates["surfaceContainerLowest"]?.data,
        surfaceContainerLow: childStates["surfaceContainerLow"]?.data,
        surfaceContainer: childStates["surfaceContainer"]?.data,
        surfaceContainerHigh: childStates["surfaceContainerHigh"]?.data,
        surfaceContainerHighest: childStates["surfaceContainerHighest"]?.data,
        onSurfaceVariant: childStates["onSurfaceVariant"]?.data,
        outline: childStates["outline"]?.data,
        outlineVariant: childStates["outlineVariant"]?.data,
        shadow: childStates["shadow"]?.data,
        scrim: childStates["scrim"]?.data,
        inverseSurface: childStates["inverseSurface"]?.data,
        onInverseSurface: childStates["onInverseSurface"]?.data,
        inversePrimary: childStates["inversePrimary"]?.data,
        surfaceTint: childStates["surfaceTint"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
        "brightness": EnumClass<Brightness>(null, Brightness.values),
        "primary": ColorClass(null),
        "onPrimary": ColorClass(null),
        "primaryContainer": ColorClass(null),
        "onPrimaryContainer": ColorClass(null),
        "primaryFixed": ColorClass(null),
        "primaryFixedDim": ColorClass(null),
        "onPrimaryFixed": ColorClass(null),
        "onPrimaryFixedVariant": ColorClass(null),
        "secondary": ColorClass(null),
        "onSecondary": ColorClass(null),
        "secondaryContainer": ColorClass(null),
        "onSecondaryContainer": ColorClass(null),
        "secondaryFixed": ColorClass(null),
        "secondaryFixedDim": ColorClass(null),
        "onSecondaryFixed": ColorClass(null),
        "onSecondaryFixedVariant": ColorClass(null),
        "tertiary": ColorClass(null),
        "onTertiary": ColorClass(null),
        "tertiaryContainer": ColorClass(null),
        "onTertiaryContainer": ColorClass(null),
        "tertiaryFixed": ColorClass(null),
        "tertiaryFixedDim": ColorClass(null),
        "onTertiaryFixed": ColorClass(null),
        "onTertiaryFixedVariant": ColorClass(null),
        "error": ColorClass(null),
        "onError": ColorClass(null),
        "errorContainer": ColorClass(null),
        "onErrorContainer": ColorClass(null),
        "surface": ColorClass(null),
        "onSurface": ColorClass(null),
        "surfaceDim": ColorClass(null),
        "surfaceBright": ColorClass(null),
        "surfaceContainerLowest": ColorClass(null),
        "surfaceContainerLow": ColorClass(null),
        "surfaceContainer": ColorClass(null),
        "surfaceContainerHigh": ColorClass(null),
        "surfaceContainerHighest": ColorClass(null),
        "onSurfaceVariant": ColorClass(null),
        "outline": ColorClass(null),
        "outlineVariant": ColorClass(null),
        "shadow": ColorClass(null),
        "scrim": ColorClass(null),
        "inverseSurface": ColorClass(null),
        "onInverseSurface": ColorClass(null),
        "inversePrimary": ColorClass(null),
        "surfaceTint": ColorClass(null),
      };
}
