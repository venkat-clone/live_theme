part of 'theme_cubit.dart';

class ThemeCubitState {
  ThemeCubitState(this.theme, { this.searchQuery,this.deviceWidth = 320, this.deviceHeight = 640});
  final AppThemeState theme;
  final double deviceWidth;
  final double deviceHeight;
  final String? searchQuery;

  ThemeCubitState copyWith({
    AppThemeState? theme,
    double? deviceWidth,
    double? deviceHeight,
    String? searchQuery,
  }) {
    return ThemeCubitState(
      theme ?? this.theme,
      deviceWidth: deviceWidth ?? this.deviceWidth,
      deviceHeight: deviceHeight ?? this.deviceHeight,
      searchQuery:searchQuery
    );
  }
}
