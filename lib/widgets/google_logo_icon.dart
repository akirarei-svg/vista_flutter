import 'dart:math' as math;
import 'package:flutter/material.dart';

class GoogleLogoIcon extends StatelessWidget {
  const GoogleLogoIcon({super.key, this.size = 20});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size.square(size),
        painter: _GoogleLogoPainter(),
      ),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = w * 0.21;
    final radius = (w - stroke) / 2;
    final center = Offset(w / 2, h / 2);
    final rect = Rect.fromCircle(center: center, radius: radius);

    Paint arcPaint(Color color) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.butt;

    // Red top-left arc (-142 deg to -45 deg)
    canvas.drawArc(
      rect,
      -142 * math.pi / 180,
      97 * math.pi / 180,
      false,
      arcPaint(const Color(0xFFEA4335)),
    );

    // Yellow left arc (142 deg to 218 deg)
    canvas.drawArc(
      rect,
      142 * math.pi / 180,
      76 * math.pi / 180,
      false,
      arcPaint(const Color(0xFFFBBC05)),
    );

    // Green bottom arc (42 deg to 144 deg)
    canvas.drawArc(
      rect,
      42 * math.pi / 180,
      102 * math.pi / 180,
      false,
      arcPaint(const Color(0xFF34A853)),
    );

    // Blue right arc (-8 deg to 46 deg)
    canvas.drawArc(
      rect,
      -8 * math.pi / 180,
      54 * math.pi / 180,
      false,
      arcPaint(const Color(0xFF4285F4)),
    );

    // Blue horizontal bar from center to right edge
    final barPaint = Paint()
      ..color = const Color(0xFF4285F4)
      ..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(
        center.dx - stroke * 0.05,
        center.dy - stroke * 0.48,
        radius + stroke * 0.52,
        stroke * 0.94,
      ),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
