import 'package:flutter/material.dart';
import '../theme/vista_theme.dart';

enum GearArtworkType {
  mirrorlessCamera,
  cinemaCamera,
  zoomLens,
  flashUnit,
  drone,
  cinemaLight,
  wirelessMic,
}

enum StoreArtworkType {
  kinoLens,
  apertureLab,
}

class GearArtwork extends StatelessWidget {
  const GearArtwork({
    super.key,
    required this.type,
    this.size = 96,
  });

  final GearArtworkType type;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: VistaColors.surface,
          borderRadius: BorderRadius.circular(size >= 80 ? 16 : 12),
        ),
        padding: EdgeInsets.all(size * 0.12),
        child: CustomPaint(
          painter: switch (type) {
            GearArtworkType.mirrorlessCamera => _MirrorlessCameraPainter(),
            GearArtworkType.cinemaCamera => _CinemaCameraPainter(),
            GearArtworkType.zoomLens => _ZoomLensPainter(),
            GearArtworkType.flashUnit => _FlashUnitPainter(),
            GearArtworkType.drone => _DronePainter(),
            GearArtworkType.cinemaLight => _CinemaLightPainter(),
            GearArtworkType.wirelessMic => _WirelessMicPainter(),
          },
        ),
      ),
    );
  }
}

class StoreThumbnailArtwork extends StatelessWidget {
  const StoreThumbnailArtwork({
    super.key,
    required this.type,
    this.size = 56,
  });

  final StoreArtworkType type;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _StoreThumbPainter(type: type),
          ),
        ),
      ),
    );
  }
}

class _MirrorlessCameraPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bodyPaint = Paint()..color = const Color(0xFF1F2328);
    final gripPaint = Paint()..color = const Color(0xFF14171A);
    final metalPaint = Paint()..color = const Color(0xFFB4BDC6);
    final mountInnerPaint = Paint()..color = const Color(0xFF2B3138);
    final sensorPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF0E6E6A), Color(0xFF24476B), Color(0xFF1A2530)],
      ).createShader(Rect.fromLTWH(w * 0.35, h * 0.38, w * 0.35, h * 0.32));

    // EVF hump
    final evfPath = Path()
      ..moveTo(w * 0.34, h * 0.28)
      ..lineTo(w * 0.42, h * 0.14)
      ..lineTo(w * 0.65, h * 0.14)
      ..lineTo(w * 0.72, h * 0.28)
      ..close();
    canvas.drawPath(evfPath, bodyPaint);

    // Top dials
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.14, h * 0.20, w * 0.15, h * 0.08),
        const Radius.circular(3),
      ),
      gripPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.74, h * 0.21, w * 0.13, h * 0.07),
        const Radius.circular(3),
      ),
      gripPaint,
    );

    // Camera main body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.08, h * 0.26, w * 0.84, h * 0.58),
        Radius.circular(w * 0.10),
      ),
      bodyPaint,
    );

    // Left grip contour
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.08, h * 0.29, w * 0.22, h * 0.54),
        Radius.circular(w * 0.08),
      ),
      gripPaint,
    );

    // Red shutter accent ring
    canvas.drawCircle(
      Offset(w * 0.20, h * 0.34),
      w * 0.025,
      Paint()..color = const Color(0xFFD9534F),
    );

    // E-mount silver ring
    final mountCenter = Offset(w * 0.54, h * 0.56);
    canvas.drawCircle(mountCenter, w * 0.24, metalPaint);
    canvas.drawCircle(mountCenter, w * 0.20, mountInnerPaint);

    // Full-frame sensor reflection
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: mountCenter,
          width: w * 0.26,
          height: h * 0.19,
        ),
        const Radius.circular(2),
      ),
      sensorPaint,
    );

    // Subtle specular glint on sensor
    canvas.drawLine(
      Offset(w * 0.44, h * 0.50),
      Offset(w * 0.52, h * 0.50),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.35)
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CinemaCameraPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bodyPaint = Paint()..color = const Color(0xFF1A1D21);
    final accentPaint = Paint()..color = const Color(0xFF2B3036);
    final lensPaint = Paint()..color = const Color(0xFF111315);

    // Compact box-style cinema camera body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.14, h * 0.24, w * 0.72, h * 0.56),
        Radius.circular(w * 0.08),
      ),
      bodyPaint,
    );

    // Top dials / hotshoe
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.22, h * 0.16, w * 0.20, h * 0.09),
        const Radius.circular(3),
      ),
      accentPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.58, h * 0.18, w * 0.18, h * 0.07),
        const Radius.circular(3),
      ),
      accentPaint,
    );

    // Protruding prime lens
    final center = Offset(w * 0.44, h * 0.55);
    canvas.drawCircle(center, w * 0.25, lensPaint);
    canvas.drawCircle(center, w * 0.19, accentPaint);
    canvas.drawCircle(
      center,
      w * 0.13,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xFF1B5B58), Color(0xFF0D141B)],
        ).createShader(Rect.fromCircle(center: center, radius: w * 0.13)),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FlashUnitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final darkPaint = Paint()..color = const Color(0xFF1B1E22);
    final headPaint = Paint()..color = const Color(0xFF2A2F35);
    final diffuserPaint = Paint()..color = const Color(0xFFE5E9ED);

    // Tilted flash head
    canvas.save();
    canvas.translate(w * 0.50, h * 0.28);
    canvas.rotate(-0.18);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: w * 0.44, height: h * 0.28),
        Radius.circular(w * 0.07),
      ),
      headPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(-w * 0.04, 0),
          width: w * 0.26,
          height: h * 0.18,
        ),
        const Radius.circular(4),
      ),
      diffuserPaint,
    );
    canvas.restore();

    // Vertical speedlight body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.35, h * 0.40, w * 0.30, h * 0.44),
        Radius.circular(w * 0.07),
      ),
      darkPaint,
    );

    // Hotshoe foot
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.39, h * 0.82, w * 0.22, h * 0.08),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFF9EA7B0),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ZoomLensPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final barrelPaint = Paint()..color = const Color(0xFF1F2328);
    final ringPaint = Paint()..color = const Color(0xFF111315);
    final accentPaint = Paint()..color = const Color(0xFF9EA7B0);
    final glassPaint = Paint()
      ..shader = const RadialGradient(
        colors: [Color(0xFF2B6F6C), Color(0xFF18222B)],
      ).createShader(Rect.fromLTWH(w * 0.28, h * 0.08, w * 0.44, h * 0.14));

    // Lens barrel
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.24, h * 0.12, w * 0.52, h * 0.72),
        Radius.circular(w * 0.08),
      ),
      barrelPaint,
    );

    // Top glass oval
    canvas.drawOval(
      Rect.fromLTWH(w * 0.27, h * 0.08, w * 0.46, h * 0.14),
      glassPaint,
    );

    // Textured zoom & focus rings
    canvas.drawRect(Rect.fromLTWH(w * 0.22, h * 0.28, w * 0.56, h * 0.18), ringPaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.23, h * 0.54, w * 0.54, h * 0.16), ringPaint);

    // Mount base
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.29, h * 0.80, w * 0.42, h * 0.10),
        const Radius.circular(3),
      ),
      accentPaint,
    );

    // G-badge dot
    canvas.drawCircle(
      Offset(w * 0.36, h * 0.50),
      w * 0.032,
      Paint()..color = const Color(0xFFD97706),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DronePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bodyPaint = Paint()..color = const Color(0xFF454B52);
    final armPaint = Paint()
      ..color = const Color(0xFF2D3238)
      ..strokeWidth = w * 0.075
      ..strokeCap = StrokeCap.round;
    final propPaint = Paint()
      ..color = const Color(0xFF1A1D21)
      ..strokeWidth = w * 0.035
      ..strokeCap = StrokeCap.round;

    // 4 arms
    canvas.drawLine(Offset(w * 0.44, h * 0.46), Offset(w * 0.14, h * 0.28), armPaint);
    canvas.drawLine(Offset(w * 0.56, h * 0.46), Offset(w * 0.86, h * 0.28), armPaint);
    canvas.drawLine(Offset(w * 0.44, h * 0.56), Offset(w * 0.18, h * 0.74), armPaint);
    canvas.drawLine(Offset(w * 0.56, h * 0.56), Offset(w * 0.82, h * 0.74), armPaint);

    // Propellers
    for (final pt in [
      Offset(w * 0.14, h * 0.28),
      Offset(w * 0.86, h * 0.28),
      Offset(w * 0.18, h * 0.74),
      Offset(w * 0.82, h * 0.74),
    ]) {
      canvas.drawLine(
        Offset(pt.dx - w * 0.11, pt.dy - h * 0.02),
        Offset(pt.dx + w * 0.11, pt.dy + h * 0.02),
        propPaint,
      );
      canvas.drawCircle(pt, w * 0.035, bodyPaint);
    }

    // Center chassis
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(w * 0.5, h * 0.52), width: w * 0.34, height: h * 0.26),
        Radius.circular(w * 0.08),
      ),
      bodyPaint,
    );

    // Front gimbal camera
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.62),
      w * 0.075,
      Paint()..color = const Color(0xFF111315),
    );
    canvas.drawCircle(
      Offset(w * 0.5, h * 0.62),
      w * 0.035,
      Paint()..color = VistaColors.accentTeal,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CinemaLightPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final bodyPaint = Paint()..color = const Color(0xFF23272D);
    final panelPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFFFF7D6), Color(0xFFFDE68A)],
      ).createShader(Rect.fromLTWH(w * 0.2, h * 0.18, w * 0.6, h * 0.45));

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.14, h * 0.14, w * 0.72, h * 0.54),
        Radius.circular(w * 0.08),
      ),
      bodyPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.20, h * 0.20, w * 0.60, h * 0.42),
        Radius.circular(w * 0.04),
      ),
      panelPaint,
    );
    canvas.drawLine(
      Offset(w * 0.5, h * 0.68),
      Offset(w * 0.5, h * 0.88),
      Paint()
        ..color = const Color(0xFF23272D)
        ..strokeWidth = w * 0.09
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _WirelessMicPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final darkPaint = Paint()..color = const Color(0xFF1B1E22);
    final screenPaint = Paint()..color = const Color(0xFF0B7A75);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.14, h * 0.22, w * 0.34, h * 0.56),
        Radius.circular(w * 0.08),
      ),
      darkPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.52, h * 0.22, w * 0.34, h * 0.56),
        Radius.circular(w * 0.08),
      ),
      darkPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.20, h * 0.30, w * 0.22, h * 0.18),
        const Radius.circular(3),
      ),
      screenPaint,
    );
    canvas.drawCircle(
      Offset(w * 0.69, h * 0.38),
      w * 0.06,
      Paint()..color = const Color(0xFF525860),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _StoreThumbPainter extends CustomPainter {
  _StoreThumbPainter({required this.type});

  final StoreArtworkType type;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    if (type == StoreArtworkType.kinoLens) {
      final bg = Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0C181C), Color(0xFF172D33), Color(0xFF0D1418)],
        ).createShader(Offset.zero & size);
      canvas.drawRect(Offset.zero & size, bg);

      // Subtle studio shelf lines
      final shelfPaint = Paint()
        ..color = Colors.white.withValues(alpha: 0.10)
        ..strokeWidth = 1.4;
      for (final y in [0.28, 0.50, 0.72]) {
        canvas.drawLine(Offset(w * 0.08, h * y), Offset(w * 0.55, h * y), shelfPaint);
      }

      // Cinema camera silhouette on tripod
      final rigPaint = Paint()..color = const Color(0xFF090D10);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.42, h * 0.30, w * 0.36, h * 0.22),
          const Radius.circular(4),
        ),
        rigPaint,
      );
      canvas.drawCircle(
        Offset(w * 0.76, h * 0.41),
        w * 0.08,
        Paint()..color = VistaColors.accentTealBright.withValues(alpha: 0.45),
      );
      final legPaint = Paint()
        ..color = const Color(0xFF090D10)
        ..strokeWidth = 2.6;
      canvas.drawLine(Offset(w * 0.60, h * 0.52), Offset(w * 0.44, h * 0.94), legPaint);
      canvas.drawLine(Offset(w * 0.60, h * 0.52), Offset(w * 0.76, h * 0.94), legPaint);
    } else {
      final bg = Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF23252A), Color(0xFF111316)],
        ).createShader(Offset.zero & size);
      canvas.drawRect(Offset.zero & size, bg);

      // Warm subtle spotlight glow
      canvas.drawCircle(
        Offset(w * 0.52, h * 0.48),
        w * 0.34,
        Paint()..color = const Color(0xFFD6A888).withValues(alpha: 0.22),
      );

      // Camera silhouette held in center
      final camPaint = Paint()..color = const Color(0xFF0B0C0E);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(w * 0.50, h * 0.48), width: w * 0.54, height: h * 0.36),
          const Radius.circular(6),
        ),
        camPaint,
      );
      canvas.drawCircle(
        Offset(w * 0.46, h * 0.50),
        w * 0.14,
        Paint()..color = const Color(0xFF2F353C),
      );
      canvas.drawCircle(
        Offset(w * 0.46, h * 0.50),
        w * 0.08,
        Paint()..color = const Color(0xFF0F4C4A),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _StoreThumbPainter oldDelegate) {
    return oldDelegate.type != type;
  }
}
