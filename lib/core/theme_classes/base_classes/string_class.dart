

import 'package:app_demo/core/theme_classes/base_classes/DataCalss.dart';

class StringClass extends DataClass<String> {


  StringClass(super.data);

  @override
  StringClass update(String? newData) {
    return StringClass(newData);
  }
}