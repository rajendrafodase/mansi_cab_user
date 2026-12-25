import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTTextTheme {
  GTTextTheme._();

  static TextTheme lightTextTheme = TextTheme(
    headlineLarge: const TextStyle().copyWith(
      fontSize: GTSize.fontSize32,
      fontWeight: FontWeight.w800,
      color: GTColor.black,
    ),
    headlineMedium: const TextStyle().copyWith(
      fontSize: GTSize.fontSize28,
      fontWeight: FontWeight.w700,
      color: GTColor.black,
    ),
    headlineSmall: const TextStyle().copyWith(
      fontSize: GTSize.fontSize24,
      fontWeight: FontWeight.w600,
      color: GTColor.black,
    ),
    titleLarge: const TextStyle().copyWith(
      fontSize: GTSize.fontSize20,
      fontWeight: FontWeight.w600,
      color: GTColor.black,
    ),
    titleMedium: const TextStyle().copyWith(
      fontSize: GTSize.fontSize16,
      fontWeight: FontWeight.w500,
      color: GTColor.black,
    ),
    titleSmall: const TextStyle().copyWith(
      fontSize: GTSize.fontSize14,
      fontWeight: FontWeight.w400,
      color: GTColor.black,
    ),
    bodyLarge: const TextStyle().copyWith(
      fontSize: GTSize.fontSize14,
      fontWeight: FontWeight.w500,
      color: GTColor.black,
    ),
    bodyMedium: const TextStyle().copyWith(
      fontSize: GTSize.fontSize14,
      fontWeight: FontWeight.w400,
      color: GTColor.black,
    ),
    bodySmall: const TextStyle().copyWith(
      fontSize: GTSize.fontSize12,
      fontWeight: FontWeight.w500,
      color: GTColor.black,
    ),
    labelLarge: const TextStyle().copyWith(
      fontSize: GTSize.fontSize12,
      fontWeight: FontWeight.normal,
      color: GTColor.black,
    ),
    labelMedium: const TextStyle().copyWith(
      fontSize: GTSize.fontSize11,
      fontWeight: FontWeight.normal,
      color: GTColor.black,
    ),
  );
}
