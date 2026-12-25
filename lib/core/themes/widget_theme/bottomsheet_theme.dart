import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTBottomSheetTheme {
  GTBottomSheetTheme._();

  static BottomSheetThemeData lightBottomSheetTheme = BottomSheetThemeData(
    backgroundColor: GTColor.white,
    modalBackgroundColor: GTColor.white,
    constraints: const BoxConstraints(
      minWidth: double.infinity,
      minHeight: 200,
    ),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  );
}
