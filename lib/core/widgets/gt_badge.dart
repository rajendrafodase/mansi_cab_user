import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class GTBadge extends StatelessWidget {
  final String text;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? imageColor;
  final double? radius;

  // Text properties
  final double? fontSize;
  final FontWeight? fontWeight;
  final String? fontFamily;
  final Color? textColor;
  final String image;
  final bool isPng;
  final bool showBorder;
  final Color borderColor;
  final List<BoxShadow>? boxShadow;
  final GTBadgeImagePosition imagePosition;

  const GTBadge({
    super.key,
    required this.text,
    this.padding,
    this.backgroundColor,
    this.imageColor,
    this.radius,
    this.fontSize,
    this.fontWeight,
    this.fontFamily,
    this.textColor,
    this.image = '',
    this.isPng = true,
    this.boxShadow,
    this.showBorder = false,

    this.borderColor = GTColor.transparent,
    this.imagePosition = GTBadgeImagePosition.left,
  });

  @override
  Widget build(BuildContext context) {
    final imageWidget = image.isNotEmpty
        ? (isPng
              ? Image.asset(
                  image,
                  color: imageColor,
                  height: GTSize.size12,
                  width: GTSize.size12,
                )
              : SvgPicture.asset(
                  image,
                  color: imageColor,
                  height: GTSize.size12,
                  width: GTSize.size12,
                ))
        : null;

    return GTRoundedContainer(
      padding:
          padding ??
          const EdgeInsets.symmetric(
            horizontal: GTSize.size8,
            vertical: GTSize.padding3,
          ),
      backgroundColor: backgroundColor ?? GTColor.darkGrey,
      radius: radius ?? 5,
      showBorder: showBorder,
      borderColor: borderColor,
      boxShadow: boxShadow,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (imageWidget != null &&
              imagePosition == GTBadgeImagePosition.left) ...[
            imageWidget,
            SizedBox(width: GTSize.size5),
          ],

          GTText(
            text: text,
            fontSize: fontSize ?? GTSize.fontSize10,
            fontWeight: fontWeight ?? FontWeight.w400,
            fontFamily: fontFamily ?? GTFont.fontLight,
            textColor: textColor ?? GTColor.black,
          ),

          if (imageWidget != null &&
              imagePosition == GTBadgeImagePosition.right) ...[
            SizedBox(width: GTSize.size5),
            imageWidget,
          ],
        ],
      ),
    );
  }
}

enum GTBadgeImagePosition { left, right }
