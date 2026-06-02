import 'dart:math' as math;

import 'package:flutter/material.dart';

class SplashBackground extends StatelessWidget {
  const SplashBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _SplashBackgroundPainter(),
      size: Size.infinite,
    );
  }
}

class _SplashBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        const Color(0xFF2A2418),
        const Color(0xFF141210),
        const Color(0xFF0A0A0A),
      ],
      stops: const [0.0, 0.35, 1.0],
    );
    canvas.drawRect(rect, Paint()..shader = gradient.createShader(rect));

    final glowRect = Rect.fromLTWH(0, 0, size.width, size.height * 0.28);
    final glowGradient = RadialGradient(
      center: Alignment.topCenter,
      radius: 1.1,
      colors: [
        const Color(0xFF8B7A2B).withValues(alpha: 0.35),
        Colors.transparent,
      ],
    );
    canvas.drawRect(
      glowRect,
      Paint()..shader = glowGradient.createShader(glowRect),
    );

    const dotColor = Color(0xFFD4AF37);
    const cols = 36;
    const rows = 14;
    final cellW = size.width / cols;
    final cellH = (size.height * 0.22) / rows;

    for (var row = 0; row < rows; row++) {
      for (var col = 0; col < cols; col++) {
        final fade = 1 - (row / rows);
        final edgeFade = 1 -
            (math.max(
                  (col - cols / 2).abs() / (cols / 2),
                  0.0,
                ) *
                0.55);
        final alpha = fade * edgeFade * 0.22;
        if (alpha <= 0.01) continue;

        final x = col * cellW + cellW / 2;
        final y = row * cellH + cellH / 2;
        canvas.drawCircle(
          Offset(x, y),
          1.2,
          Paint()..color = dotColor.withValues(alpha: alpha),
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
