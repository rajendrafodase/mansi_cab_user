import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';


class GTAppTheme {
  GTAppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'RobotoRegular',
    brightness: Brightness.light,
    disabledColor: GTColor.grey,
    primaryColor: GTColor.primary,
    textTheme: GTTextTheme.lightTextTheme,
    chipTheme: GTChipTheme.lightChipTheme,
    scaffoldBackgroundColor: GTColor.pageBackground,
    appBarTheme: GTAppBarTheme.lightAppBarTheme,
    checkboxTheme: GTCheckboxTheme.lightCheckboxTheme,
    bottomSheetTheme: GTBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: GTElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: GTOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: GTTextFormFieldTheme.lightInputDecorationTheme,
    tabBarTheme: GTTabBarTheme.lightTabBarTheme,
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {TargetPlatform.iOS: ZoomPageTransitionsBuilder()},
    ),
    tooltipTheme: GTTooltipTheme.lightTooltipThemes,
  );
}
