import 'package:app_demo/core/theme_classes/app_theme_state.dart';
import 'package:bloc/bloc.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeCubitState> {
  ThemeCubit() : super(ThemeCubitState(AppThemeState.initial()));

  void updateTheme(AppThemeState theme) {
    emit(state.copyWith(theme: theme));
  }

  void updateDeviceSize({double? width, double? height}) {
    emit(state.copyWith(deviceWidth: width, deviceHeight: height));
  }
}
