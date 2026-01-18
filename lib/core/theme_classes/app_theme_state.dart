import 'package:live_theme/core/theme_classes/app_bar_theme.dart';
import 'package:live_theme/core/theme_classes/bottom_appbar_theme_state.dart';
import 'package:live_theme/core/theme_classes/bottom_navigation_bar_theme_state.dart';
import 'package:live_theme/core/theme_classes/button_theme_state.dart';
import 'package:live_theme/core/theme_classes/buttons/floating_action_button_theme_data_state.dart';
import 'package:live_theme/core/theme_classes/color_scheme_state.dart';
import 'package:live_theme/core/theme_classes/buttons/elevated_button_theme_data_state.dart';
import 'package:live_theme/core/theme_classes/buttons/filled_button_theme_data_state.dart';
import 'package:live_theme/core/theme_classes/buttons/outlined_button_theme_data_state.dart';
import 'package:live_theme/core/theme_classes/buttons/text_button_theme_data_state.dart';
import 'package:live_theme/core/theme_classes/buttons/toggle_button_theme_data_state.dart';
import 'package:live_theme/core/theme_classes/buttons/icon_button_theme_data_state.dart';
import 'package:live_theme/core/theme_classes/buttons/segmented_button_theme_data_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/DataCalss.dart';
import 'package:live_theme/core/theme_classes/base_classes/color_class.dart';
import 'package:live_theme/core/theme_classes/text_theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/theme_state.dart';
import 'package:live_theme/core/theme_classes/base_classes/enum_class.dart';
import 'package:flutter/material.dart';

// Pickers
import 'package:live_theme/core/theme_classes/pickers/date_picker_theme_state.dart';
import 'package:live_theme/core/theme_classes/pickers/time_picker_theme_state.dart';
import 'package:live_theme/core/theme_classes/pickers/search_bar_theme_state.dart';
import 'package:live_theme/core/theme_classes/pickers/search_view_theme_state.dart';

// Menus
import 'package:live_theme/core/theme_classes/menus/menu_bar_theme_state.dart';
import 'package:live_theme/core/theme_classes/menus/menu_theme_state.dart';
import 'package:live_theme/core/theme_classes/menus/dropdown_menu_theme_state.dart';
import 'package:live_theme/core/theme_classes/menus/popup_menu_theme_state.dart';

// Navigation
import 'package:live_theme/core/theme_classes/navigation/navigation_bar_theme_state.dart';
import 'package:live_theme/core/theme_classes/navigation/navigation_drawer_theme_state.dart';
import 'package:live_theme/core/theme_classes/navigation/navigation_rail_theme_state.dart';
import 'package:live_theme/core/theme_classes/navigation/tab_bar_theme_state.dart';

// Surfaces
import 'package:live_theme/core/theme_classes/surfaces/dialog_theme_state.dart';
import 'package:live_theme/core/theme_classes/surfaces/divider_theme_state.dart';
import 'package:live_theme/core/theme_classes/surfaces/drawer_theme_state.dart';
import 'package:live_theme/core/theme_classes/surfaces/expansion_tile_theme_state.dart';
import 'package:live_theme/core/theme_classes/lists_tables/list_tile_theme_state.dart';

// Inputs
import 'package:live_theme/core/theme_classes/inputs/radio_theme_state.dart';
import 'package:live_theme/core/theme_classes/inputs/switch_theme_state.dart';
import 'package:live_theme/core/theme_classes/inputs/slider_theme_state.dart';
import 'package:live_theme/core/theme_classes/inputs/text_selection_theme_state.dart';

// Feedback
import 'package:live_theme/core/theme_classes/feedback/snack_bar_theme_state.dart';
import 'package:live_theme/core/theme_classes/feedback/tooltip_theme_state.dart';
import 'package:live_theme/core/theme_classes/feedback/progress_indicator_theme_state.dart';


class AppThemeState extends ThemeState<ThemeData> {
  AppThemeState(super.data, super.childStates);

  AppThemeState.initial() : this(ThemeData(), initialStates);
//   cannot implement for actionIconTheme , pageTransitionsTheme


  // ChipThemeData,


  @override
  AppThemeState update(ThemeData? newData) {
    return AppThemeState(
      ThemeData(

        inputDecorationTheme: childStates["inputDecorationTheme"]?.data,

        floatingActionButtonTheme: childStates["floatingActionButtonTheme"]?.data, 
        colorSchemeSeed: childStates["colorSchemeSeed"]?.data,
        buttonTheme: childStates["buttonTheme"]?.data,
        appBarTheme: childStates["appBarTheme"]?.data,
        bottomAppBarTheme: childStates["bottomAppBarTheme"]?.data,
        bottomNavigationBarTheme: childStates["bottomNavigationBarTheme"]?.data,
        colorScheme: childStates["colorScheme"]?.data,
        elevatedButtonTheme: childStates["elevatedButtonTheme"]?.data,
        filledButtonTheme: childStates["filledButtonTheme"]?.data,
        outlinedButtonTheme: childStates["outlinedButtonTheme"]?.data,
        textButtonTheme: childStates["textButtonTheme"]?.data,
        toggleButtonsTheme: childStates["toggleButtonsTheme"]?.data,
        iconButtonTheme: childStates["iconButtonTheme"]?.data,
        segmentedButtonTheme: childStates["segmentedButtonTheme"]?.data,
        materialTapTargetSize: childStates["materialTapTargetSize"]?.data,

        // Pickers
        datePickerTheme: childStates["datePickerTheme"]?.data,
        timePickerTheme: childStates["timePickerTheme"]?.data,
        searchBarTheme: childStates["searchBarTheme"]?.data,
        searchViewTheme: childStates["searchViewTheme"]?.data,

        // Menus
        menuBarTheme: childStates["menuBarTheme"]?.data,
        menuTheme: childStates["menuTheme"]?.data,
        dropdownMenuTheme: childStates["dropdownMenuTheme"]?.data,
        popupMenuTheme: childStates["popupMenuTheme"]?.data,

        // Navigation
        navigationBarTheme: childStates["navigationBarTheme"]?.data,
        navigationDrawerTheme: childStates["navigationDrawerTheme"]?.data,
        navigationRailTheme: childStates["navigationRailTheme"]?.data,
        tabBarTheme: childStates["tabBarTheme"]?.data,

        // Surfaces
        dialogTheme: childStates["dialogTheme"]?.data,
        dividerTheme: childStates["dividerTheme"]?.data,
        drawerTheme: childStates["drawerTheme"]?.data,
        expansionTileTheme: childStates["expansionTileTheme"]?.data,
        listTileTheme: childStates["listTileTheme"]?.data,

        // Inputs
        radioTheme: childStates["radioTheme"]?.data,
        switchTheme: childStates["switchTheme"]?.data,
        sliderTheme: childStates["sliderTheme"]?.data,
        textSelectionTheme: childStates["textSelectionTheme"]?.data,

        // Feedback
        snackBarTheme: childStates["snackBarTheme"]?.data,
        tooltipTheme: childStates["tooltipTheme"]?.data,
        progressIndicatorTheme: childStates["progressIndicatorTheme"]?.data,


        shadowColor: childStates["shadowColor"]?.data,
        primaryColorLight: childStates["primaryColorLight"]?.data,
        primaryColorDark: childStates["primaryColorDark"]?.data,
        primaryTextTheme: childStates["primaryTextTheme"]?.data,
        brightness: childStates["brightness"]?.data,
        primaryColor: childStates["primaryColor"]?.data,
        canvasColor: childStates["canvasColor"]?.data,
        scaffoldBackgroundColor: childStates["scaffoldBackgroundColor"]?.data,
        cardColor: childStates["cardColor"]?.data,
        dividerColor: childStates["dividerColor"]?.data,
        focusColor: childStates["focusColor"]?.data,
        hoverColor: childStates["hoverColor"]?.data,
        highlightColor: childStates["highlightColor"]?.data,
        splashColor: childStates["splashColor"]?.data,
        unselectedWidgetColor: childStates["unselectedWidgetColor"]?.data,
        disabledColor: childStates["disabledColor"]?.data,
        secondaryHeaderColor: childStates["secondaryHeaderColor"]?.data,
        dialogBackgroundColor: childStates["dialogBackgroundColor"]?.data,
        indicatorColor: childStates["indicatorColor"]?.data,
        hintColor: childStates["hintColor"]?.data,
        textTheme: childStates["textTheme"]?.data,
      ),
      childStates,
    );
  }

  static Map<String, DataClass> get initialStates => {
    "buttonTheme": ButtonThemeState.initial(),
    "floatingActionButtonTheme":FloatingActionButtonThemeDataState.initial(),
    "appBarTheme": AppBarThemeState.initial(),
    "bottomAppBarTheme": BottomAppBarThemeState.initial(),
    "bottomNavigationBarTheme": BottomNavigationBarThemeState.initial(),
    "colorScheme": ColorSchemeState.initial(),
    "elevatedButtonTheme": ElevatedButtonThemeDataState.initial(),
    "filledButtonTheme": FilledButtonThemeDataState.initial(),
    "outlinedButtonTheme": OutlinedButtonThemeDataState.initial(),
    "textButtonTheme": TextButtonThemeDataState.initial(),
    "toggleButtonsTheme": ToggleButtonThemeDataState.initial(),
    "iconButtonTheme": IconButtonThemeDataState.initial(),
    "segmentedButtonTheme": SegmentedButtonThemeDataState.initial(),

    // Pickers
    "datePickerTheme": DatePickerThemeDataState.initial(),
    "timePickerTheme": TimePickerThemeDataState.initial(),
    "searchBarTheme": SearchBarThemeDataState.initial(),
    "searchViewTheme": SearchViewThemeDataState.initial(),

    // Menus
    "menuBarTheme": MenuBarThemeDataState.initial(),
    "menuTheme": MenuThemeDataState.initial(),
    "dropdownMenuTheme": DropdownMenuThemeDataState.initial(),
    "popupMenuTheme": PopupMenuThemeDataState.initial(),

    // Navigation
    "navigationBarTheme": NavigationBarThemeDataState.initial(),
    "navigationDrawerTheme": NavigationDrawerThemeDataState.initial(),
    "navigationRailTheme": NavigationRailThemeDataState.initial(),
    "tabBarTheme": TabBarThemeDataState.initial(),

    // Surfaces
    "dialogTheme": DialogThemeDataState.initial(),
    "dividerTheme": DividerThemeDataState.initial(),
    "drawerTheme": DrawerThemeDataState.initial(),
    "expansionTileTheme": ExpansionTileThemeDataState.initial(),
    "listTileTheme": ListTileThemeDataState.initial(),

    // Inputs
    "radioTheme": RadioThemeDataState.initial(),
    "switchTheme": SwitchThemeDataState.initial(),
    "sliderTheme": SliderThemeDataState.initial(),
    "textSelectionTheme": TextSelectionThemeDataState.initial(),

    // Feedback
    "snackBarTheme": SnackBarThemeDataState.initial(),
    "tooltipTheme": TooltipThemeDataState.initial(),
    "progressIndicatorTheme": ProgressIndicatorThemeDataState.initial(),


    "brightness": EnumClass<Brightness>(null, Brightness.values),
    "primaryColor": ColorClass(null),
    "canvasColor": ColorClass(null),
    "colorSchemeSeed": ColorClass(null),
    "scaffoldBackgroundColor": ColorClass(null),
    "cardColor": ColorClass(null),
    "dividerColor": ColorClass(null),
    "focusColor": ColorClass(null),
    "hoverColor": ColorClass(null),
    "highlightColor": ColorClass(null),
    "splashColor": ColorClass(null),
    "unselectedWidgetColor": ColorClass(null),
    "disabledColor": ColorClass(null),
    "secondaryHeaderColor": ColorClass(null),
    "dialogBackgroundColor": ColorClass(null),
    "indicatorColor": ColorClass(null),
    "hintColor": ColorClass(null),
    "shadowColor": ColorClass(null),
    "primaryColorLight": ColorClass(null),
    "primaryColorDark": ColorClass(null),
    "textTheme": TextThemeState.initial(),
    "primaryTextTheme": TextThemeState.initial(),
    "materialTapTargetSize":EnumClass<MaterialTapTargetSize>(null,MaterialTapTargetSize.values)
  };
}
