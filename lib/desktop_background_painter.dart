
import 'package:flutter/material.dart';

import 'app_colors.dart';

class DesktopBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final grid = Paint()
      ..color = const Color(0x08FFFFFF)
      ..strokeWidth = 0.6;
    for (double x = 0; x < s.width; x += 48) {
      canvas.drawLine(Offset(x, 0), Offset(x, s.height), grid);
    }
    for (double y = 0; y < s.height; y += 48) {
      canvas.drawLine(Offset(0, y), Offset(s.width, y), grid);
    }

    void glow(Offset c, double r, Color col) => canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: [col, Colors.transparent],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );

    glow(
      Offset(s.width * 0.12, s.height * 0.9),
      s.width * 0.5,
      AppColors.blue.withOpacity(0.10),
    );
    glow(
      Offset(s.width * 0.88, s.height * 0.08),
      s.width * 0.38,
      AppColors.gold.withOpacity(0.07),
    );
  }

  @override
  bool shouldRepaint(_) => false;
}
