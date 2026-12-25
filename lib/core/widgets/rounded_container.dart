import 'package:flutter/material.dart';
import '../../../gt_export.dart';

class GTRoundedContainer extends StatelessWidget {
  const GTRoundedContainer({
    super.key,
    this.width,
    this.height,
    this.radius = GTSize.size18,
    this.child,
    this.showBorder = false,
    this.borderColor = GTColor.white,
    this.backgroundColor = GTColor.white,
    this.padding,
    this.margin,
    this.borderWidth = 1,
    this.gradient,
    this.boxShadow,
    this.constraints,
    this.onTap,
  });

  final double? width;
  final double? height;
  final double radius;
  final Color backgroundColor;
  final Gradient? gradient;
  final List<BoxShadow>? boxShadow;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Widget? child;
  final bool showBorder;
  final Color borderColor;
  final double borderWidth;
  final BoxConstraints? constraints;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        padding: padding,
        margin: margin,
        constraints: constraints,
        decoration: BoxDecoration(
          gradient: gradient,
          boxShadow: boxShadow ?? _defaultShadow,
          color: backgroundColor,
          borderRadius: BorderRadius.circular(radius),
          border:
              showBorder
                  ? Border.all(color: borderColor, width: borderWidth)
                  : null,
        ),
        child: child,
      ),
    ); // Container
  }

  static final List<BoxShadow> _defaultShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 2,
      offset: const Offset(1, 1),
    ),
  ];
}
