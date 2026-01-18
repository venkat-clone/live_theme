
import 'package:flutter/material.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';

class ColorClass extends DataClass<Color> {

  ColorClass(super.data);

  @override
  ColorClass update(Color? newData) {
    return ColorClass(newData);
  }
}