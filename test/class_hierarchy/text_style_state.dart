

import 'package:app_demo/core/theme_classes/base_classes/DataCalss.dart';
import 'package:app_demo/core/theme_classes/text_style_state.dart';
import 'package:app_demo/core/theme_classes/text_theme_state.dart';
import 'package:app_demo/core/theme_classes/base_classes/theme_state.dart';
import 'package:app_demo/feature/screen_wrapper/cubit/theme_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main(){
  group("Test Class Hierarchy for TextStyle State", (){
    test("TextStyleState must be a ThemeState , DataClass and TextStyleState", (){
      final DataClass theme = TextStyleState.initial();

      expect(theme is TextStyleState, true);
      expect(theme is ThemeState, true);
      expect(theme is DataClass, true);

    });

    test("TextThemeState all children must be ThemeState, DataClass and TextStyleState", (){
      final textThemeState = TextThemeState.initial();

      textThemeState.childStates.forEach((key,value){
        expect(value is TextStyleState, true);
        expect(value is ThemeState, true);
        expect(value is DataClass, true);
      });
    });

    test("description", (){
      final themeState = ThemeCubitState(TextThemeState.initial());

    });
  });

}