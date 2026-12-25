import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTChipTheme {
  GTChipTheme._();

  static ChipThemeData lightChipTheme = ChipThemeData(
    selectedColor: GTColor.primary,
    disabledColor: GTColor.primary,
    backgroundColor: GTColor.white,
    showCheckmark: false,

    checkmarkColor: GTColor.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(1000),
      side: const BorderSide(color: GTColor.primary),
    ),
    // RoundedRectangLeB
    labelStyle: const TextStyle(
      color: GTColor.grey,
      fontSize: GTSize.fontSize12,
      fontWeight: FontWeight.w400,
    ),
    // TextStyle
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
  ); // ChipThemeData
}
