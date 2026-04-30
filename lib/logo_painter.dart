import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:mrbril_portfolio/app_colors.dart';

class MrBrilLogo extends StatelessWidget {
  final double size;
  const MrBrilLogo({super.key, this.size = 100});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: BrilPainter(),
    );
  }
}

class BrilPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.45;

    final borderPaint = Paint()
      ..color =  AppColors.blue.withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.08
      ..strokeCap = StrokeCap.round;

    final accentPaint = Paint()
      ..color = const Color(0xFF38F5E8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.08
      ..strokeCap = StrokeCap.round;

    final hexPath = Path();
    for (int i = 0; i < 6; i++) {
      double angle = (i * 60) * math.pi / 180;
      double x = center.dx + radius * math.cos(angle);
      double y = center.dy + radius * math.sin(angle);
      if (i == 0) {
        hexPath.moveTo(x, y);
      } else {
        hexPath.lineTo(x, y);
      }
    }
    hexPath.close();
    canvas.drawPath(hexPath, borderPaint);

    /// Draw styled 'B' / Terminal Cursor inside
    final innerPath = Path();
    /// Vertical spine of the 'B'
    innerPath.moveTo(center.dx - radius * 0.3, center.dy - radius * 0.4);
    innerPath.lineTo(center.dx - radius * 0.3, center.dy + radius * 0.4);

    /// Bottom curve/bracket
    innerPath.moveTo(center.dx - radius * 0.3, center.dy + radius * 0.4);
    innerPath.lineTo(center.dx + radius * 0.2, center.dy + radius * 0.4);

    canvas.drawPath(innerPath, borderPaint);

    /// Terminal Cursor '_' at the bottom right of the 'B'
    canvas.drawLine(
      Offset(center.dx + radius * 0.1, center.dy + radius * 0.5),
      Offset(center.dx + radius * 0.4, center.dy + radius * 0.5),
      accentPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}