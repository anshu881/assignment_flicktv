import 'dart:math' as math;

import 'package:flutter/material.dart';

class WalletIcon extends StatelessWidget {
  const WalletIcon({super.key, this.size = 120});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 12 * math.pi / 180,
      child: CustomPaint(
        size: Size(size, size * 0.82),
        painter: _WalletIconPainter(),
      ),
    );
  }
}

class _WalletIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.08, h * 0.22, w * 0.84, h * 0.68),
      Radius.circular(w * 0.12),
    );

    final bodyGradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        const Color(0xFFF8D84A),
        const Color(0xFFE8B923),
        const Color(0xFFC99A12),
      ],
    );
    canvas.drawRRect(
      bodyRect,
      Paint()
        ..shader = bodyGradient.createShader(bodyRect.outerRect)
        ..style = PaintingStyle.fill,
    );

    final flapPath = Path()
      ..moveTo(w * 0.1, h * 0.24)
      ..lineTo(w * 0.9, h * 0.24)
      ..lineTo(w * 0.82, h * 0.42)
      ..lineTo(w * 0.18, h * 0.42)
      ..close();

    final flapGradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        const Color(0xFF4A6B35),
        const Color(0xFF2F4528),
      ],
    );
    canvas.drawPath(
      flapPath,
      Paint()
        ..shader = flapGradient.createShader(
          Rect.fromLTWH(0, 0, w, h * 0.42),
        ),
    );

    canvas.drawRRect(
      bodyRect,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.18)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    final highlight = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.14, h * 0.46, w * 0.22, h * 0.08),
      Radius.circular(w * 0.04),
    );
    canvas.drawRRect(
      highlight,
      Paint()..color = Colors.white.withValues(alpha: 0.18),
    );

    _drawRupeeSymbol(canvas, Offset(w * 0.5, h * 0.62), w * 0.28);
  }

  void _drawRupeeSymbol(Canvas canvas, Offset center, double fontSize) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: '₹',
        style: TextStyle(
          color: Colors.white,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          height: 1,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    textPainter.paint(
      canvas,
      center - Offset(textPainter.width / 2, textPainter.height / 2),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
