import 'package:flutter/material.dart';

import '../../gt_export.dart';

class GTCommonButton {
  static Widget getGradientButton({
    required String text,
    required VoidCallback onPressed,
    double? width,
    double? height,
    double? borderRadius,
    List<Color>? gradientColors,
    TextStyle? textStyle,
    bool isLoading = false,
  }) {
    return Container(
      width: width ?? double.infinity,
      height: height ?? GTSize.size50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius ?? GTSize.padding14),
        gradient: LinearGradient(
          colors: gradientColors ?? const [Color(0xff6B3EFF), Color(0xff3F6BFF)],
        ),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? GTSize.padding14),
          ),
        ),
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? const SizedBox(
          height: 20,
          width: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
        )
            : Text(
          text,
          style: textStyle ??
              const TextStyle(
                fontSize: GTSize.size16,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                fontFamily: GTFont.fontMedium,
              ),
        ),
      ),
    );
  }
}