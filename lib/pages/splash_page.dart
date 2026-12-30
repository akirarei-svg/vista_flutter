import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/vista_theme.dart';
import 'onboarding_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({
    super.key,
    this.duration = const Duration(milliseconds: 3300),
  });

  static const String routeName = '/splash';

  final Duration duration;

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  // Transitions into Welcome mid-flash/wave (t = 1.56) so there is zero delay.
  static const double _maxTimelineT = 1.56;

  late final AnimationController _controller;
  Timer? _fallbackTimer;
  bool _navigated = false;

  void _navigateToOnboarding() {
    if (_navigated || !mounted) return;
    _navigated = true;
    _fallbackTimer?.cancel();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 150),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const OnboardingPage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          if (MediaQuery.disableAnimationsOf(context)) return child;
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _navigateToOnboarding();
        }
      })
      ..forward();

    // Safeguard against Android emulator Choreographer vsync stalls.
    _fallbackTimer = Timer(
      widget.duration + const Duration(milliseconds: 350),
      _navigateToOnboarding,
    );
  }

  @override
  void dispose() {
    _fallbackTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  static double _clamp(double v, double a, double b) =>
      v < a ? a : (v > b ? b : v);

  static double _lerp(double a, double b, double t) => a + (b - a) * t;

  static double _easeOut(double t) {
    final c = _clamp(t, 0, 1);
    return 1 - math.pow(1 - c, 3).toDouble();
  }

  static double _easeInOut(double t) {
    final c = _clamp(t, 0, 1);
    return c < 0.5
        ? 4 * c * c * c
        : 1 - math.pow(-2 * c + 2, 3).toDouble() / 2;
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Scaffold(
      backgroundColor: VistaColors.surface,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _navigateToOnboarding,
        child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          // Exact timeline math ported from vista_splash_animated.html
          final t = reduceMotion
              ? _maxTimelineT
              : _controller.value * _maxTimelineT;

          final pIn = _easeOut(t / 0.36);

          double ty = 0;
          double rot = 0;
          double lScale = _lerp(0.84, 1.0, pIn);
          double glintOp = 0;
          double glintSc = 0.6;
          double flashOp = 0;
          double waveOp = 0;
          double waveSc = 1.0;
          double calibRot = _lerp(-18, 0, pIn);
          double haloSc = _lerp(0.78, 1.0, pIn);

          bool d1Lit = false;
          bool d2Lit = false;
          bool d3Flash = false;

          // CEKREK 1 (f/4.0)
          if (t >= 0.42 && t < 0.64) {
            d1Lit = true;
            final u = (t - 0.42) / 0.22;
            final k =
                u < 0.42 ? _easeOut(u / 0.42) : 1 - _easeOut((u - 0.42) / 0.58);
            ty = 4.1 * k;
            rot = -12 * k;
            lScale = 1 - 0.035 * k;
            calibRot = 5 * k;
            glintOp = (u > 0.32 && u < 0.65)
                ? math.sin(((u - 0.32) / 0.33) * math.pi) * 0.38
                : 0;
            glintSc = _lerp(0.7, 1.1, u);
          }
          // CEKREK 2 (f/5.6)
          else if (t >= 0.72 && t < 0.94) {
            d1Lit = true;
            d2Lit = true;
            final u = (t - 0.72) / 0.22;
            final k =
                u < 0.42 ? _easeOut(u / 0.42) : 1 - _easeOut((u - 0.42) / 0.58);
            ty = 7.0 * k;
            rot = -20 * k;
            lScale = 1 - 0.045 * k;
            calibRot = -6 * k;
            glintOp = (u > 0.32 && u < 0.65)
                ? math.sin(((u - 0.32) / 0.33) * math.pi) * 0.46
                : 0;
            glintSc = _lerp(0.7, 1.14, u);
          }
          // CEKREK 3 + HOLD (f/8.0) — exact original pace
          else if (t >= 1.06 && t < 1.44) {
            d1Lit = true;
            d2Lit = true;
            d3Flash = true;
            final closeP = _easeOut((t - 1.06) / 0.11);
            ty = 9.05 * closeP;
            rot = -28 * closeP;
            lScale = 1 - 0.065 * closeP;
            haloSc = 1 - 0.05 * closeP;
            calibRot = 10 * closeP;
          }
          // FLASH RELEASE & WAVE — navigates directly to Welcome once wave ends (t = 1.92)
          else if (t >= 1.44) {
            d1Lit = true;
            d2Lit = true;
            d3Flash = true;
            final openP = _easeOut((t - 1.44) / 0.24);
            ty = 9.05 * (1 - openP);
            rot = -28 * (1 - openP);
            final pop = t < 1.62
                ? _easeOut((t - 1.44) / 0.10) *
                    (1 - _easeInOut((t - 1.54) / 0.18))
                : 0.0;
            lScale = 1 + 0.06 * pop;
            haloSc = 1 + 0.05 * pop;

            final fu = (t - 1.44) / 0.48;
            if (fu < 1 && !reduceMotion) {
              flashOp = fu < 0.12
                  ? (fu / 0.12) * 0.94
                  : 0.94 * math.pow(1 - (fu - 0.12) / 0.88, 2.2).toDouble();
              glintOp = fu < 0.15
                  ? (fu / 0.15)
                  : math.pow(1 - (fu - 0.15) / 0.85, 2.0).toDouble();
              glintSc = _lerp(0.6, 2.15, _easeOut(fu));
              waveOp = (1 - fu) * 0.72;
              waveSc = _lerp(1.0, 2.35, _easeOut(fu));
            }
          }

          // Reveal VISTA wordmark, teal rule & tagline right after Cekrek 1 (t >= 0.64)
          final wP = reduceMotion ? 1.0 : _easeOut((t - 0.64) / 0.32);
          final rP = reduceMotion ? 1.0 : _easeOut((t - 0.72) / 0.22);
          final tgP = reduceMotion ? 1.0 : _easeOut((t - 0.78) / 0.26);

          return Stack(
            fit: StackFit.expand,
            children: [
              // Subtle editorial dot grids (top-right & bottom-left)
              const Positioned(
                top: 96,
                right: 34,
                child: ExcludeSemantics(child: _DotGridPattern()),
              ),
              const Positioned(
                bottom: 152,
                left: 34,
                child: ExcludeSemantics(child: _DotGridPattern()),
              ),

              // Main centered stage + wordmark
              SafeArea(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 58),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // 280x280 Aperture Stage
                        SizedBox(
                          width: 280,
                          height: 280,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Halo circle
                              Opacity(
                                opacity: pIn,
                                child: Transform.scale(
                                  scale: haloSc,
                                  child: Container(
                                    width: 280,
                                    height: 280,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFF6F7F6),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ),
                              // Calibration ring
                              Opacity(
                                opacity: pIn,
                                child: Transform.scale(
                                  scale: haloSc,
                                  child: Transform.rotate(
                                    angle: calibRot * math.pi / 180,
                                    child: Container(
                                      width: 208,
                                      height: 208,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: const Color(0xFFE8EBEE),
                                          width: 1,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              // Expanding teal flash wave
                              if (waveOp > 0.001)
                                Opacity(
                                  opacity: _clamp(waveOp, 0, 1),
                                  child: Transform.scale(
                                    scale: waveSc,
                                    child: Container(
                                      width: 120,
                                      height: 120,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: VistaColors.accentTeal,
                                          width: 2.5,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              // 4 Crosshair calibration ticks
                              const Positioned(
                                top: 24,
                                child: _CalibrationTick(vertical: true),
                              ),
                              const Positioned(
                                bottom: 24,
                                child: _CalibrationTick(vertical: true),
                              ),
                              const Positioned(
                                left: 24,
                                child: _CalibrationTick(vertical: false),
                              ),
                              const Positioned(
                                right: 24,
                                child: _CalibrationTick(vertical: false),
                              ),
                              // Geometric 6-blade Lens Shutter SVG port
                              Opacity(
                                opacity: pIn,
                                child: Transform.scale(
                                  scale: lScale,
                                  child: Semantics(
                                    label: 'VISTA Camera Lens Shutter',
                                    child: CustomPaint(
                                      size: const Size.square(122),
                                      painter: _LensShutterPainter(
                                        barrelProgress: pIn,
                                        bladeTranslateY: ty,
                                        irisRotationDeg: rot,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              // Lens glint burst
                              if (glintOp > 0.001)
                                IgnorePointer(
                                  child: Opacity(
                                    opacity: _clamp(glintOp, 0, 1),
                                    child: Transform.scale(
                                      scale: glintSc,
                                      child: Container(
                                        width: 160,
                                        height: 160,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: RadialGradient(
                                            colors: [
                                              Color(0xFAFFFFFF),
                                              Color(0x3D0B7A75),
                                              Color(0x000B7A75),
                                            ],
                                            stops: [0.0, 0.46, 0.74],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Wordmark + Teal Rule + Tagline
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Opacity(
                                opacity: wP,
                                child: Transform.translate(
                                  offset: Offset(0, _lerp(18, 0, wP)),
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 8),
                                    child: Text(
                                      'VISTA',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 27,
                                        fontWeight: FontWeight.w700,
                                        color: VistaColors.inkPrimary,
                                        letterSpacing: _lerp(14, 8, wP),
                                        height: 1.1,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              Opacity(
                                opacity: rP,
                                child: Transform.scale(
                                  scaleX: rP,
                                  child: Container(
                                    width: 26,
                                    height: 2.5,
                                    decoration: BoxDecoration(
                                      color: VistaColors.accentTeal,
                                      borderRadius: BorderRadius.circular(99),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              Opacity(
                                opacity: tgP,
                                child: Transform.translate(
                                  offset: Offset(0, _lerp(10, 0, tgP)),
                                  child: const Text(
                                    'Abadikan Lebih Banyak, Tanpa Khawatir.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: VistaColors.inkSecondary,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Bottom shot indicators + subtitle
              Positioned(
                left: 24,
                right: 24,
                bottom: 0,
                child: SafeArea(
                  top: false,
                  minimum: const EdgeInsets.only(bottom: 44),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _ShotDot(lit: d1Lit, flash: false),
                          const SizedBox(width: 9),
                          _ShotDot(lit: d2Lit, flash: false),
                          const SizedBox(width: 9),
                          _ShotDot(lit: false, flash: d3Flash),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'MULTI-TOKO RENTAL KAMERA',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.8,
                          color: VistaColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Full-screen radial camera flash overlay
              if (flashOp > 0.001)
                Positioned.fill(
                  child: IgnorePointer(
                    child: Opacity(
                      opacity: _clamp(flashOp, 0, 1),
                      child: const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            center: Alignment(0, -0.18),
                            radius: 1.15,
                            colors: [
                              Color(0xFFFFFFFF),
                              Color(0xF2FFFFFF),
                              Color(0xD1EAF3F2),
                            ],
                            stops: [0.0, 0.40, 1.0],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
        ),
      ),
    );
  }
}

class _ShotDot extends StatelessWidget {
  const _ShotDot({
    required this.lit,
    required this.flash,
  });

  final bool lit;
  final bool flash;

  @override
  Widget build(BuildContext context) {
    final color = flash
        ? VistaColors.accentTeal
        : (lit ? VistaColors.inkPrimary : const Color(0xFFE8EBEE));
    final scale = flash ? 1.38 : (lit ? 1.18 : 1.0);

    return AnimatedScale(
      scale: scale,
      duration: const Duration(milliseconds: 140),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        width: 7,
        height: 7,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class _CalibrationTick extends StatelessWidget {
  const _CalibrationTick({required this.vertical});

  final bool vertical;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: vertical ? 1.5 : 10,
        height: vertical ? 10 : 1.5,
        decoration: BoxDecoration(
          color: const Color(0x8C8A9199),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }
}

class _DotGridPattern extends StatelessWidget {
  const _DotGridPattern();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(112, 92),
      painter: _DotGridPainter(),
    );
  }
}

class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0x808A9199);
    const step = 16.0;
    for (var x = step / 2; x < size.width; x += step) {
      for (var y = step / 2; y < size.height; y += step) {
        canvas.drawCircle(Offset(x, y), 1.1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LensShutterPainter extends CustomPainter {
  _LensShutterPainter({
    required this.barrelProgress,
    required this.bladeTranslateY,
    required this.irisRotationDeg,
  });

  final double barrelProgress;
  final double bladeTranslateY;
  final double irisRotationDeg;

  @override
  void paint(Canvas canvas, Size size) {
    // Match the exact 100x100 SVG viewBox from vista_splash_animated.html
    final scale = size.width / 100.0;
    canvas.save();
    canvas.scale(scale, scale);

    const center = Offset(50, 50);

    // Outer barrel fill (#FFFFFF)
    canvas.drawCircle(
      center,
      45,
      Paint()..color = VistaColors.surface,
    );

    // Outer barrel stroke drawing clockwise from -90 deg
    final barrelPaint = Paint()
      ..color = VistaColors.inkPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.1
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: 45),
      -math.pi / 2,
      2 * math.pi * barrelProgress.clamp(0.0, 1.0),
      false,
      barrelPaint,
    );

    // Inner barrel groove
    canvas.drawCircle(
      center,
      36.5,
      Paint()
        ..color = VistaColors.inkPrimary.withValues(alpha: 0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    );

    // Clipped 6-blade iris (r = 29)
    canvas.save();
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: 29)),
    );
    canvas.translate(50, 50);
    canvas.rotate(irisRotationDeg * math.pi / 180);
    canvas.translate(-50, -50);

    final bladePaint = Paint()
      ..color = VistaColors.accentTeal
      ..style = PaintingStyle.fill;

    // 6 Blade fills
    for (var k = 0; k < 6; k++) {
      canvas.save();
      canvas.translate(50, 50);
      canvas.rotate(k * math.pi / 3);
      canvas.translate(-50, -50);
      canvas.translate(0, bladeTranslateY);
      canvas.drawRect(const Rect.fromLTWH(-10, -20, 120, 56), bladePaint);
      canvas.restore();
    }

    // 6 Blade white seams
    final seamPaint = Paint()
      ..color = VistaColors.surface
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    final x1 = 50.0 - math.max(0.2, 14.0 - bladeTranslateY) * 0.57735;

    for (var k = 0; k < 6; k++) {
      canvas.save();
      canvas.translate(50, 50);
      canvas.rotate(k * math.pi / 3);
      canvas.translate(-50, -50);
      canvas.translate(0, bladeTranslateY);
      canvas.drawLine(Offset(x1, 36), const Offset(100, 36), seamPaint);
      canvas.restore();
    }

    canvas.restore();
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LensShutterPainter oldDelegate) {
    return oldDelegate.barrelProgress != barrelProgress ||
        oldDelegate.bladeTranslateY != bladeTranslateY ||
        oldDelegate.irisRotationDeg != irisRotationDeg;
  }
}
