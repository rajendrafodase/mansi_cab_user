import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTCheckboxTheme {
  GTCheckboxTheme._();

  static CheckboxThemeData lightCheckboxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    side: const BorderSide(color: GTColor.grey, width: 2),
    checkColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) {
        return GTColor.white;
      }
      return GTColor.white;
    }),
    fillColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.selected)) {
        return GTColor.secondary; // Use your primary color here
      }
      return GTColor.white;
    }),
    overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
      if (states.contains(WidgetState.hovered)) {
        return GTColor.primary.withOpacity(0.04);
      }
      if (states.contains(WidgetState.focused) ||
          states.contains(WidgetState.pressed)) {
        return GTColor.white.withOpacity(0.12);
      }
      return null;
    }),
    visualDensity: VisualDensity.adaptivePlatformDensity,
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
  );
}
