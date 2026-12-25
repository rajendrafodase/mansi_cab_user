import 'package:flutter/material.dart';

class GTElevatedButton extends StatelessWidget {
  const GTElevatedButton({
    super.key,
    this.width = double.infinity,
    this.height,
    this.onPressed,
    required this.child,
    this.btnStyle,
    this.borderRadius = 8, // ✅ default rounded corner
  });

  final double width;
  final double? height;
  final ButtonStyle? btnStyle;
  final VoidCallback? onPressed;
  final Widget child;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: btnStyle ??
            ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(borderRadius),
              ),
            ),
        child: child,
      ),
    );
  }
}
