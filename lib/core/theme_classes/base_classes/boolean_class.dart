

import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';

class BooleanClass extends DataClass<bool> {

  BooleanClass(super.data);

  @override
  BooleanClass update(bool? newData) {
    return BooleanClass(newData);
  }
}