import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Confetti that enters from left/right, falls through the branding zone,
/// then disappears. Pure Flutter — no third-party packages.
class CelebrationOverlay extends StatefulWidget {
  const CelebrationOverlay({
    super.key,
    required this.progress,
    required this.fadeOut,
  });

  final Animation<double> progress;
  final Animation<double> fadeOut;

  @override
  State<CelebrationOverlay> createState() => _CelebrationOverlayState();
}

class _CelebrationOverlayState extends State<CelebrationOverlay> {
  late final List<_ConfettiPiece> _pieces;

  @override
  void initState() {
    super.initState();
    _pieces = _ConfettiPiece.generate(36);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([widget.progress, widget.fadeOut]),
      builder: (context, _) {
        return ClipRect(
          child: CustomPaint(
            painter: _ConfettiPainter(
              pieces: _pieces,
              progress: widget.progress.value,
              fadeOut: widget.fadeOut.value,
            ),
            size: Size.infinite,
          ),
        );
      },
    );
  }
}

class _ConfettiPiece {
  _ConfettiPiece({
    required this.fromLeft,
    required this.startYFraction,
    required this.targetXFraction,
    required this.fallDistance,
    required this.size,
    required this.color,
    required this.rotation,
    required this.type,
    required this.delay,
  });

  final bool fromLeft;
  final double startYFraction;
  final double targetXFraction;
  final double fallDistance;
  final Size size;
  final Color color;
  final double rotation;
  final int type;
  final double delay;

  static final _colors = [
    const Color(0xFFFF4D8D),
    const Color(0xFF00D4FF),
    const Color(0xFFFFE44D),
    const Color(0xFF7CFF6B),
    const Color(0xFFB44DFF),
    const Color(0xFFFF6B35),
  ];

  static List<_ConfettiPiece> generate(int count) {
    final random = math.Random(13);
    return List.generate(count, (i) {
      final fromLeft = i.isEven;
      return _ConfettiPiece(
        fromLeft: fromLeft,
        startYFraction: random.nextDouble() * 0.35,
        targetXFraction: fromLeft
            ? 0.25 + random.nextDouble() * 0.45
            : 0.3 + random.nextDouble() * 0.45,
        fallDistance: 0.45 + random.nextDouble() * 0.5,
        size: Size(
          5 + random.nextDouble() * 9,
          3 + random.nextDouble() * 5,
        ),
        color: _colors[random.nextInt(_colors.length)],
        rotation: random.nextDouble() * math.pi,
        type: random.nextInt(2),
        delay: random.nextDouble() * 0.5,
      );
    });
  }
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter({
    required this.pieces,
    required this.progress,
    required this.fadeOut,
  });

  final List<_ConfettiPiece> pieces;
  final double progress;
  final double fadeOut;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0 || fadeOut <= 0) return;

    final zoneHeight = size.height;

    for (final piece in pieces) {
      final t = ((progress - piece.delay) / (1 - piece.delay)).clamp(0.0, 1.0);
      if (t <= 0) continue;

      final horizontal = Curves.easeInOut.transform(t.clamp(0.0, 0.72) / 0.72);
      final fall = Curves.easeIn.transform(
        ((t - 0.25) / 0.75).clamp(0.0, 1.0),
      );

      final startX = piece.fromLeft ? -16.0 : size.width + 16;
      final endX = size.width * piece.targetXFraction;
      final x = startX + (endX - startX) * horizontal;

      final startY = zoneHeight * piece.startYFraction;
      final endY = startY + zoneHeight * piece.fallDistance;
      final y = startY + (endY - startY) * fall;

      if (y < 0 || y > zoneHeight || x < -20 || x > size.width + 20) continue;

      final enterFade = Curves.easeOut.transform(t.clamp(0.0, 0.2) / 0.2);
      final opacity = (enterFade * fadeOut).clamp(0.0, 1.0);
      if (opacity <= 0) continue;

      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(piece.rotation + t * math.pi * 1.5);

      final paint = Paint()..color = piece.color.withValues(alpha: opacity);

      if (piece.type == 0) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset.zero,
              width: piece.size.width,
              height: piece.size.height,
            ),
            const Radius.circular(1.5),
          ),
          paint,
        );
      } else {
        final path = Path()
          ..moveTo(-piece.size.width / 2, 0)
          ..quadraticBezierTo(
            0,
            -piece.size.height * 1.8,
            piece.size.width / 2,
            0,
          );
        canvas.drawPath(
          path,
          paint
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      }

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.fadeOut != fadeOut;
  }
}
