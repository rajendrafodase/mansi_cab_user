import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTRegularText extends GTText {
  const GTRegularText({
    super.key,
    required super.text,
    required super.fontSize,
    super.textColor,
    super.textAlign,
    super.maxLines,
    super.height,
    super.overflow,
    super.softWrap,
    super.letterSpacing,
    super.textDecoration,
  }) : super(
    fontFamily: GTFont.fontThin,
    fontWeight: FontWeight.w400,
  );
}

class GTMediumText extends GTText {
  const GTMediumText({
    super.key,
    required super.text,
    required super.fontSize,
    super.textColor,
    super.textAlign,
    super.maxLines,
    super.height,
    super.overflow,
    super.softWrap,
    super.letterSpacing,
    super.textDecoration,
  }) : super(
    fontFamily: GTFont.fontMedium,
    fontWeight: FontWeight.w500,
  );
}

class GTBoldText extends GTText {
  const GTBoldText({
    super.key,
    required super.text,
    required super.fontSize,
    super.textColor,
    super.textAlign,
    super.maxLines,
    super.height,
    super.overflow,
    super.softWrap,
    super.letterSpacing,
    super.textDecoration,
  }) : super(
    fontFamily: GTFont.fontBold,
    fontWeight: FontWeight.w700,
  );
}

class GTLightText extends GTText {
  const GTLightText({
    super.key,
    required super.text,
    required super.fontSize,
    super.textColor,
    super.textAlign,
    super.maxLines,
    super.height,
    super.overflow,
    super.softWrap,
    super.letterSpacing,
    super.textDecoration,
  }) : super(
    fontFamily: GTFont.fontLight,
    fontWeight: FontWeight.w300,
  );
}
