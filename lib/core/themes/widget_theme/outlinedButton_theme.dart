import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTOutlinedButtonTheme {
  GTOutlinedButtonTheme._();

  static final lightOutlinedButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      elevation: 0,
      foregroundColor: GTColor.primary,
      backgroundColor: GTColor.white,
      side: const BorderSide(color: GTColor.primary),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      textStyle: const TextStyle(
        fontSize: GTSize.fontSize14,
        color: GTColor.white,
        fontWeight: FontWeight.w700,
        fontFamily: GTFont.fontMedium,
      ),
      // TextStyle
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );
}
