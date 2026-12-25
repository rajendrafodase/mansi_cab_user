import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTTextFormFieldTheme {
  GTTextFormFieldTheme._();

  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 2,
    prefixIconColor: GTColor.primary,
    suffixIconColor: GTColor.primary,
    // constraints: const BoxConstraints. expand (height: Sizes.inputFieldHeight)e
    labelStyle: const TextStyle().copyWith(
      fontSize: GTSize.fontSize12,
      color: GTColor.black,
      fontWeight: FontWeight.w400,
    ),
    hintStyle: const TextStyle().copyWith(
      fontSize: GTSize.fontSize12,
      color: GTColor.grey,
      fontWeight: FontWeight.w400,
    ),
    errorStyle: const TextStyle().copyWith(
      fontStyle: FontStyle.normal,
      fontWeight: FontWeight.w400,
      fontSize: GTSize.fontSize10,
      color: GTColor.textError,
    ),

    floatingLabelBehavior: FloatingLabelBehavior.never,
    floatingLabelStyle: const TextStyle().copyWith(
      fontSize: GTSize.fontSize12,
      color: GTColor.black,
      fontWeight: FontWeight.w400,
    ),

    fillColor: GTColor.white,
    filled: true,
    border: InputBorder.none,
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(GTSize.borderRadius15),
      borderSide: const BorderSide(width: 0, color: GTColor.grey),
    ),
    focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(GTSize.borderRadius15),
      borderSide: const BorderSide(color: GTColor.primary),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(GTSize.borderRadius15),
      borderSide: const BorderSide(width: 1, color: GTColor.error),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(GTSize.borderRadius15),
      borderSide: const BorderSide(width: 1, color: GTColor.error),
    ),
  );
  // InputDecorationTheme
}
