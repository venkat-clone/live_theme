import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';

abstract class ThemeState<T> extends DataClass<T> {

  final Map<String, DataClass> childStates;
  ThemeState(super.data, this.childStates);

  @override
  DataClass<T> update(T? newData);


  DataClass<T> updateChild(String childName, dynamic newData){
    childStates[childName] = newData;
    final updatedState = update(null);
    return updatedState;
  }
}


