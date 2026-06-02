import 'package:flutter/material.dart';

enum FeatureIconType { tap, contactless, refund }

class FeatureItem {
  const FeatureItem({
    required this.title,
    required this.description,
    required this.iconType,
  });

  final String title;
  final String description;
  final FeatureIconType iconType;
}

const kFeatureItems = [
  FeatureItem(
    title: 'Single tap payments',
    description: 'Enjoy seamless payments without the wait for OTPs',
    iconType: FeatureIconType.tap,
  ),
  FeatureItem(
    title: 'Zero failures',
    description: 'Zero payment failures ensure you never miss an order',
    iconType: FeatureIconType.contactless,
  ),
  FeatureItem(
    title: 'Real-time refunds',
    description:
        'No need to wait for refunds. blinkit Money refunds are instant!',
    iconType: FeatureIconType.refund,
  ),
];

class FeatureCard extends StatelessWidget {
  const FeatureCard({super.key, required this.item});

  final FeatureItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2A2A)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FeatureIcon(type: item.iconType),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.description,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.55),
                    fontSize: 13,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FeatureIcon extends StatelessWidget {
  const FeatureIcon({super.key, required this.type});

  final FeatureIconType type;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2A2A2A)),
      ),
      child: CustomPaint(
        painter: _FeatureIconPainter(type),
        size: const Size(52, 52),
      ),
    );
  }
}

class _FeatureIconPainter extends CustomPainter {
  _FeatureIconPainter(this.type);

  final FeatureIconType type;

  static const _yellow = Color(0xFFF5C842);
  static const _skin = Color(0xFFE8B896);

  @override
  void paint(Canvas canvas, Size size) {
    switch (type) {
      case FeatureIconType.tap:
        _drawTapIcon(canvas, size);
      case FeatureIconType.contactless:
        _drawContactlessIcon(canvas, size);
      case FeatureIconType.refund:
        _drawRefundIcon(canvas, size);
    }
  }

  void _drawPhone(Canvas canvas, Offset topLeft, double w, double h) {
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(topLeft.dx, topLeft.dy, w, h),
      Radius.circular(w * 0.18),
    );
    canvas.drawRRect(rect, Paint()..color = _yellow);
    canvas.drawRRect(
      rect,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.15)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8,
    );
  }

  void _drawHand(Canvas canvas, List<Offset> points) {
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (final p in points.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    path.close();
    canvas.drawPath(path, Paint()..color = _skin);
  }

  void _drawTapIcon(Canvas canvas, Size size) {
    _drawPhone(canvas, const Offset(22, 10), 22, 34);
    _drawHand(canvas, const [
      Offset(8, 28),
      Offset(18, 22),
      Offset(24, 26),
      Offset(22, 38),
      Offset(10, 40),
    ]);
    canvas.drawCircle(
      const Offset(30, 24),
      3,
      Paint()..color = Colors.white.withValues(alpha: 0.9),
    );
  }

  void _drawContactlessIcon(Canvas canvas, Size size) {
    _drawPhone(canvas, const Offset(20, 12), 24, 36);
    _drawHand(canvas, const [
      Offset(6, 30),
      Offset(16, 24),
      Offset(22, 28),
      Offset(20, 42),
      Offset(8, 44),
    ]);
    for (var i = 0; i < 3; i++) {
      final path = Path()
        ..addArc(
          Rect.fromCenter(
            center: const Offset(32, 22),
            width: 10 + i * 6.0,
            height: 10 + i * 6.0,
          ),
          -2.4,
          1.6,
        );
      canvas.drawPath(
        path,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.85 - i * 0.2)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4,
      );
    }
  }

  void _drawRefundIcon(Canvas canvas, Size size) {
    _drawPhone(canvas, const Offset(20, 12), 24, 36);
    _drawHand(canvas, const [
      Offset(6, 30),
      Offset(16, 24),
      Offset(22, 28),
      Offset(20, 42),
      Offset(8, 44),
    ]);
    canvas.drawCircle(
      const Offset(32, 24),
      7,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    canvas.drawLine(
      const Offset(32, 20),
      const Offset(32, 28),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.9)
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _FeatureIconPainter oldDelegate) =>
      oldDelegate.type != type;
}
