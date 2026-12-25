import 'package:flutter/material.dart';
import 'package:mansi_cab_user/gt_export.dart';

class RoundedProgressBar extends StatelessWidget {
  final double value; // 0.0 to 1.0
  final Color progressColor;
  final Color backgroundColor;
  final Color textColor;
  final double strokeWidth;
  final double size;
  final double textSize;

  const RoundedProgressBar({
    super.key,
    required this.value,
    this.progressColor = Colors.green,
    this.backgroundColor = Colors.grey,
    this.strokeWidth = 8,
    this.size = 80,
    this.textSize = GTSize.fontSize14,
    this.textColor = GTColor.black,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RoundedProgressPainter(
          value: value,
          progressColor: progressColor,
          backgroundColor: backgroundColor,
          strokeWidth: strokeWidth,
        ),
        child: Center(
          child: GTText(
            text:"${(value * 100).toInt()}%",
              fontWeight: FontWeight.w500,
              fontSize: textSize,
              textColor: textColor,
          ),
        ),
      ),
    );
  }
}

class _RoundedProgressPainter extends CustomPainter {
  final double value;
  final Color progressColor;
  final Color backgroundColor;
  final double strokeWidth;

  _RoundedProgressPainter({
    required this.value,
    required this.progressColor,
    required this.backgroundColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.width / 2);

    final backgroundPaint = Paint()
      ..color = backgroundColor.withOpacity(0.3)
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Draw background circle
    canvas.drawCircle(center, radius, backgroundPaint);

    // Draw progress arc
    final sweepAngle = 2 * 3.141592653589793 * value;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -3.141592653589793 / 2, // start from top
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}