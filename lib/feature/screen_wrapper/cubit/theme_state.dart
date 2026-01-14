part of 'theme_cubit.dart';

class ThemeCubitState {
  ThemeCubitState(this.theme, {this.deviceWidth = 320, this.deviceHeight = 640});
  final AppThemeState theme;
  final double deviceWidth;
  final double deviceHeight;

  ThemeCubitState copyWith({
    AppThemeState? theme,
    double? deviceWidth,
    double? deviceHeight,
  }) {
    return ThemeCubitState(
      theme ?? this.theme,
      deviceWidth: deviceWidth ?? this.deviceWidth,
      deviceHeight: deviceHeight ?? this.deviceHeight,
    );
  }
}
