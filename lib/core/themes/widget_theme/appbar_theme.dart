import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTAppBarTheme {
  GTAppBarTheme._();

  static const lightAppBarTheme = AppBarTheme(
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: false,
    backgroundColor: GTColor.white,
    iconTheme: IconThemeData(color: GTColor.primary, size: GTSize.size25),
    actionsIconTheme: IconThemeData(color: GTColor.white, size: GTSize.size14),
    titleTextStyle: TextStyle(
      fontSize: GTSize.fontSize14,
      fontWeight: FontWeight.w700,
      color: GTColor.white,
    ),
    toolbarHeight: 56.0,
  );
}
