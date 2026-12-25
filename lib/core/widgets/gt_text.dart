import 'package:flutter/material.dart';

class GTText extends StatelessWidget {
  final String? text;
  final double fontSize;
  final Color? textColor;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
  final Color? decorationColor;
  final TextDecorationStyle? decorationStyle;
  final String? fontFamily;
  final int? maxLines;
  final double? height;
  final TextOverflow? overflow;
  final bool? softWrap;
  final double? letterSpacing;

  const GTText({
    super.key,
    this.text,
    this.fontFamily,
    this.textColor,
    this.fontWeight,
    this.textAlign,
    this.textDecoration,
    this.maxLines,
    this.height = 1.4,
    this.overflow = TextOverflow.clip,
    this.softWrap,
    this.letterSpacing,
    this.decorationColor,
    required this.fontSize,
    this.decorationStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? '',
      softWrap: softWrap,
      style: TextStyle(
        fontSize: fontSize,
        color: textColor,
        fontWeight: fontWeight,
        decoration: textDecoration,
        height: height,
        fontFamily: fontFamily,
        letterSpacing: letterSpacing,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        decorationThickness: 2,
      ),
      textAlign: textAlign,
      overflow: overflow,
      maxLines: maxLines,
    );
  }
}