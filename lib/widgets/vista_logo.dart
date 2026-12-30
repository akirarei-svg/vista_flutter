import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/vista_theme.dart';

/// Circular lens barrel + 6-blade teal aperture mark matching
/// vista_logo_minimal.svg and vista_splash_animated.html.
class VistaLogoMark extends StatelessWidget {
  const VistaLogoMark({
    super.key,
    this.size = 28,
    this.ringColor,
    this.apertureColor,
    this.seamColor,
  });

  final double size;
  final Color? ringColor;
  final Color? apertureColor;
  final Color? seamColor;

  @override
  Widget build(BuildContext context) {
    final p = context.vistaPalette;
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size.square(size),
        painter: _VistaMinimalLogoPainter(
          ringColor: ringColor ?? p.inkPrimary,
          apertureColor: apertureColor ?? p.accentPrimary,
          seamColor: seamColor ?? p.surface,
        ),
      ),
    );
  }
}

class _VistaMinimalLogoPainter extends CustomPainter {
  _VistaMinimalLogoPainter({
    required this.ringColor,
    required this.apertureColor,
    required this.seamColor,
  });

  final Color ringColor;
  final Color apertureColor;
  final Color seamColor;

  @override
  void paint(Canvas canvas, Size size) {
    // Exact 48x48 viewBox from vista_logo_minimal.svg
    final scale = size.width / 48.0;
    canvas.save();
    canvas.scale(scale, scale);

    const center = Offset(24, 24);

    // Outer barrel ring
    canvas.drawCircle(
      center,
      19,
      Paint()
        ..color = ringColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6,
    );

    // Subtle inner groove ring
    canvas.drawCircle(
      center,
      15.3,
      Paint()
        ..color = ringColor.withValues(alpha: 0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );

    // Clipped 6-blade geometric aperture (r = 12.2)
    canvas.save();
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: 12.2)),
    );

    final bladePaint = Paint()
      ..color = apertureColor
      ..style = PaintingStyle.fill;
    for (var k = 0; k < 6; k++) {
      canvas.save();
      canvas.translate(24, 24);
      canvas.rotate(k * math.pi / 3);
      canvas.translate(-24, -24);
      canvas.drawRect(const Rect.fromLTWH(0, 0, 48, 18.1), bladePaint);
      canvas.restore();
    }

    final seamPaint = Paint()
      ..color = seamColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.35
      ..strokeCap = StrokeCap.round;
    for (var k = 0; k < 6; k++) {
      canvas.save();
      canvas.translate(24, 24);
      canvas.rotate(k * math.pi / 3);
      canvas.translate(-24, -24);
      canvas.drawLine(
        const Offset(20.6, 18.1),
        const Offset(48, 18.1),
        seamPaint,
      );
      canvas.restore();
    }

    canvas.restore();
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _VistaMinimalLogoPainter oldDelegate) {
    return oldDelegate.ringColor != ringColor ||
        oldDelegate.apertureColor != apertureColor ||
        oldDelegate.seamColor != seamColor;
  }
}

class VistaBrandHeader extends StatelessWidget {
  const VistaBrandHeader({
    super.key,
    this.logoSize = 26,
    this.fontSize = 15.5,
    this.darkSurface = false,
  });

  final double logoSize;
  final double fontSize;
  final bool darkSurface;

  @override
  Widget build(BuildContext context) {
    final textColor =
        darkSurface ? VistaColors.inkOnDark : VistaColors.inkPrimary;
    final apertureColor =
        darkSurface ? VistaColors.accentTealBright : VistaColors.accentTeal;
    final seamColor =
        darkSurface ? VistaColors.dark : VistaColors.surface;

    return Semantics(
      label: 'VISTA',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          VistaLogoMark(
            size: logoSize,
            ringColor: textColor,
            apertureColor: apertureColor,
            seamColor: seamColor,
          ),
          const SizedBox(width: 8),
          ExcludeSemantics(
            child: Text(
              'VISTA',
              style: VistaTextStyles.wordmark.copyWith(
                fontSize: fontSize,
                letterSpacing: fontSize * 0.24,
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
