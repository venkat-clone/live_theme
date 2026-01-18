

import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';

class DoubleClass extends DataClass<double> {

  DoubleClass(super.data);

  @override
  DoubleClass update(double? newData) {
    return DoubleClass(newData);
  }
}