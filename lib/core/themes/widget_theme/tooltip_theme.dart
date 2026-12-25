import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTTooltipTheme {
  GTTooltipTheme._();

  static TooltipThemeData lightTooltipThemes = TooltipThemeData(
    height: 21,
    padding: const EdgeInsets.all(8),
    verticalOffset: 30,
    textStyle: const TextStyle(fontSize: GTSize.fontSize12),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(4),
      color: GTColor.secondary,
    ),
    preferBelow: false,
  ); //
}
