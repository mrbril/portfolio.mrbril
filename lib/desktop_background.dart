import 'package:flutter/material.dart';

import 'desktop_background_painter.dart';

/// Desktop background: grid lines + two radial glows

class DesktopBg extends StatelessWidget {
  const DesktopBg({super.key});

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: DesktopBackgroundPainter(),
    child: const SizedBox.expand(),
  );
}
