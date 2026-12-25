import 'dart:core';
import 'package:mansi_cab_user/gt_export.dart';
import 'package:flutter/material.dart';

enum ShimmerShape { rectangle, circle }

class GlobalShimmer extends StatelessWidget {
  final double? width;
  final double? height;
  final double radius;
  final ShimmerShape shape;

  const GlobalShimmer({
    super.key,
    this.width,
    this.height,
    this.radius = GTSize.borderRadius8,
    this.shape = ShimmerShape.rectangle,
  });

  @override
  Widget build(BuildContext context) {
    double? finalWidth = width;
    double? finalHeight = height;
    if (shape == ShimmerShape.circle) {
      final double size = width ?? 50;
      finalWidth = size;
      finalHeight = size;
    } else {
      finalHeight = height ?? 20;
      finalWidth = width ?? double.infinity;
    }

    return Shimmer.fromColors(
      baseColor: GTColor.softGrey,
      highlightColor: GTColor.white,
      child: Container(
        width: finalWidth,
        height: finalHeight,
        decoration: BoxDecoration(
          color: GTColor.softGrey,
          shape:
              shape == ShimmerShape.circle
                  ? BoxShape.circle
                  : BoxShape.rectangle,
          borderRadius:
              shape == ShimmerShape.rectangle
                  ? BorderRadius.circular(radius)
                  : null,
        ), // BoxDecoration
      ), // Container
    );
  }
}
