import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTElevatedButtonTheme {
  GTElevatedButtonTheme._();

  static final lightElevatedButtonTheme = ElevatedButtonThemeData(
    style: ButtonStyle(
      elevation: WidgetStateProperty.all(0),
      foregroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.disabled)) {
          return GTColor.softGrey; //  your custom disabled text/icon color
        }
        return GTColor.softGrey; // default text color
      }),
      backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.disabled)) {
          return GTColor.softGrey; //  your custom disabled bg
        }
        return GTColor.textColorMain; // default bg
      }),
      padding: WidgetStateProperty.all(
        const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      ),
      textStyle: WidgetStateProperty.all(
        const TextStyle(
          fontSize: GTSize.fontSize14,
          fontWeight: FontWeight.w700,
          fontFamily: GTFont.fontMedium,
        ),
      ),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(GTSize.padding7),
        ),
      ),
    ),
  );
}
