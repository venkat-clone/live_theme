import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:flutter/material.dart';

class EnumClass<T> extends DataClass<T> {
  EnumClass(super.data, this.values);

  final List<T> values;

  @override
  DataClass<T> update(T? newData) {
    return EnumClass(newData, values);
  }
}

extension EnumClassExtenction on EnumClass {
  static EnumClass get alignment => EnumClass<Alignment>(null, [
    Alignment.center,
    Alignment.centerLeft,
    Alignment.centerRight,
    Alignment.topLeft,
    Alignment.topRight,
    Alignment.topCenter,
    Alignment.bottomCenter,
    Alignment.bottomLeft,
    Alignment.bottomRight,
  ]);
}
