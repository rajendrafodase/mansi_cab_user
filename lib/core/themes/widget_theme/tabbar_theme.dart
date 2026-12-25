import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTTabBarTheme {
  GTTabBarTheme._();

  static TabBarThemeData lightTabBarTheme = TabBarThemeData(
    indicator: UnderlineTabIndicator(
      borderRadius: BorderRadius.circular(2),
      borderSide: const BorderSide(color: GTColor.primary, width: 2),
    ),
    indicatorSize: TabBarIndicatorSize.tab,
    labelColor: GTColor.primary,
    unselectedLabelColor: GTColor.darkGrey,
    labelStyle: const TextStyle(
      fontWeight: FontWeight.w600,
      fontSize: GTSize.fontSize14,
      color: GTColor.primary,
      letterSpacing: GTSize.letterSpacing25,
      fontFamily: GTFont.fontMedium,
    ),
    unselectedLabelStyle: const TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: GTSize.fontSize14,
      color: GTColor.darkGrey,
      letterSpacing: GTSize.letterSpacing25,
      fontFamily: GTFont.fontMedium,
    ),
    overlayColor: const WidgetStatePropertyAll(GTColor.primary),
    dividerColor: GTColor.white,
  ); // TabBarTheme
}
