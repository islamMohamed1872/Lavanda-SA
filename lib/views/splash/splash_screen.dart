import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/services/session_manager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _entryCtrl;
  late AnimationController _loopCtrl;
  late AnimationController _particleCtrl;

  // Entry
  late Animation<double> _circleMorph;   // background circle expand
  late Animation<double> _logoFade;
  late Animation<double> _logoScale;
  late Animation<double> _titleFade;
  late Animation<double> _titleY;
  late Animation<double> _subtitleFade;
  late Animation<double> _lineFade;

  // Loop
  late Animation<double> _floatY;
  late Animation<double> _rotate;

  @override
  void initState() {
    super.initState();

    _entryCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );

    _loopCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3600),
    )..repeat(reverse: true);

    _particleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 6000),
    )..repeat();

    _circleMorph = CurvedAnimation(
      parent: _entryCtrl,
      curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
    );

    _logoScale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryCtrl,
        curve: const Interval(0.2, 0.55, curve: Curves.easeOutBack),
      ),
    );
    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryCtrl,
        curve: const Interval(0.2, 0.45, curve: Curves.easeIn),
      ),
    );

    _lineFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryCtrl,
        curve: const Interval(0.5, 0.65, curve: Curves.easeIn),
      ),
    );

    _titleY = Tween<double>(begin: 16, end: 0).animate(
      CurvedAnimation(
        parent: _entryCtrl,
        curve: const Interval(0.52, 0.72, curve: Curves.easeOut),
      ),
    );
    _titleFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryCtrl,
        curve: const Interval(0.52, 0.72, curve: Curves.easeOut),
      ),
    );

    _subtitleFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryCtrl,
        curve: const Interval(0.70, 1.0, curve: Curves.easeOut),
      ),
    );

    _floatY = Tween<double>(begin: -6.0, end: 6.0).animate(
      CurvedAnimation(parent: _loopCtrl, curve: Curves.easeInOut),
    );

    _rotate = Tween<double>(begin: -0.03, end: 0.03).animate(
      CurvedAnimation(parent: _loopCtrl, curve: Curves.easeInOut),
    );

    _entryCtrl.forward();

    Future.delayed(const Duration(milliseconds: 4000), () {
      if (!mounted) return;
      SessionManager().isLoggedIn
          ? context.go("/screens-holder")
          : context.go("/login");
    });
  }

  @override
  void dispose() {
    _entryCtrl.dispose();
    _loopCtrl.dispose();
    _particleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFFCF8FB),
      body: AnimatedBuilder(
        animation: Listenable.merge([_entryCtrl, _loopCtrl, _particleCtrl]),
        builder: (context, _) {
          return Stack(
            children: [
              // ── 1. Subtle gradient background ──────────────────────
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFFF8F0FA),
                      Color(0xFFFCF8FB),
                      Color(0xFFFFF0F4),
                    ],
                    stops: [0.0, 0.5, 1.0],
                  ),
                ),
              ),

              // ── 2. Expanding soft circle behind logo ────────────────
              Center(
                child: Transform.translate(
                  offset: Offset(0, -size.height * 0.08),
                  child: Transform.scale(
                    scale: _circleMorph.value,
                    child: Container(
                      width: size.width * 0.72,
                      height: size.width * 0.72,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            const Color(0xFFc3b1e1).withOpacity(0.13),
                            const Color(0xFFE8D5F5).withOpacity(0.07),
                            Colors.transparent,
                          ],
                          stops: const [0.0, 0.6, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // ── 3. Rising petal particles ───────────────────────────
              CustomPaint(
                size: size,
                painter: _PetalParticlePainter(_particleCtrl.value),
              ),

              // ── 4. Logo + orbital ring ──────────────────────────────
              Center(
                child: Transform.translate(
                  offset: Offset(0, -size.height * 0.08 + _floatY.value),
                  child: Transform.rotate(
                    angle: _rotate.value,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Outer decorative orbital
                        Opacity(
                          opacity: _logoFade.value * 0.5,
                          child: CustomPaint(
                            size: const Size(190, 190),
                            painter: _OrbitalRingPainter(),
                          ),
                        ),
                        // Logo card — frosted circle
                        Transform.scale(
                          scale: _logoScale.value,
                          child: Opacity(
                            opacity: _logoFade.value,
                            child: Container(
                              width: 200,
                              height: 200,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.85),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFc3b1e1)
                                        .withOpacity(0.22),
                                    blurRadius: 32,
                                    spreadRadius: 8,
                                  ),
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.8),
                                    blurRadius: 12,
                                    spreadRadius: -4,
                                    offset: const Offset(-4, -4),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(18),
                                child: Image.asset(
                                  'assets/images/lavanda_logo.png',
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // ── 5. Text block ───────────────────────────────────────
              Align(
                alignment: const Alignment(0, 0.30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Decorative line + diamond
                    Opacity(
                      opacity: _lineFade.value,
                      child: _DecorativeDivider(),
                    ),

                    const SizedBox(height: 22),

                    // Arabic name
                    Transform.translate(
                      offset: Offset(0, _titleY.value),
                      child: Opacity(
                        opacity: _titleFade.value,
                        child: Text(
                          'لافندا',
                          textDirection: TextDirection.rtl,
                          style: const TextStyle(
                            fontFamily: 'cookies',
                            fontSize: 42,
                            fontWeight: FontWeight.w200,
                            color: Color(0xFF3D2652),
                            letterSpacing: 4,
                            height: 1.1,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 6),

                    // Latin name
                    Opacity(
                      opacity: _subtitleFade.value,
                      child: const Text(
                        'LAVANDA',
                        style: TextStyle(
                          fontFamily: 'SF Pro Display',
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFFc3b1e1),
                          letterSpacing: 7,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Tagline
                    Opacity(
                      opacity: _subtitleFade.value,
                      child: const Text(
                        'جمالكِ، طريقتكِ',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          fontFamily: 'SF Pro Display',
                          fontSize: 13,
                          fontWeight: FontWeight.w300,
                          color: Color(0xFFB49CC9),
                          letterSpacing: 0.5,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── 6. Bottom pulse dots ────────────────────────────────
              Positioned(
                bottom: 48,
                left: 0,
                right: 0,
                child: Opacity(
                  opacity: _subtitleFade.value,
                  child: const _PulseDots(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ── Decorative divider ─────────────────────────────────────────────────────────
class _DecorativeDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _line(40),
        const SizedBox(width: 8),
        _smallDot(),
        const SizedBox(width: 6),
        _diamond(),
        const SizedBox(width: 6),
        _smallDot(),
        const SizedBox(width: 8),
        _line(40),
      ],
    );
  }

  Widget _line(double w) => Container(
    width: w,
    height: 0.6,
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Colors.transparent,
          const Color(0xFFc3b1e1).withOpacity(0.6),
        ],
      ),
    ),
  );

  Widget _smallDot() => Container(
    width: 3,
    height: 3,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: const Color(0xFFc3b1e1).withOpacity(0.5),
    ),
  );

  Widget _diamond() => Transform.rotate(
    angle: math.pi / 4,
    child: Container(
      width: 5,
      height: 5,
      decoration: BoxDecoration(
        color: const Color(0xFFc3b1e1).withOpacity(0.9),
        borderRadius: BorderRadius.circular(1),
      ),
    ),
  );
}

// ── Orbital ring painter ───────────────────────────────────────────────────────
class _OrbitalRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final paint = Paint()
      ..color = const Color(0xFFc3b1e1).withOpacity(0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    // Main circle
    canvas.drawCircle(Offset(cx, cy), size.width / 2 - 2, paint);

    // Small accent dots on the ring at cardinal + diagonal points
    final dotPaint = Paint()
      ..color = const Color(0xFFc3b1e1).withOpacity(0.55)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 8; i++) {
      final angle = (i / 8) * math.pi * 2;
      final r = size.width / 2 - 2;
      canvas.drawCircle(
        Offset(cx + math.cos(angle) * r, cy + math.sin(angle) * r),
        i % 2 == 0 ? 2.5 : 1.5,
        dotPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_OrbitalRingPainter old) => false;
}

// ── Rising petal particles ─────────────────────────────────────────────────────
// ── Rising petal particles → replace with this ─────────────────────────────────
class _PetalParticlePainter extends CustomPainter {
  final double t;

  static final List<_Petal> _petals = List.generate(20, (i) {
    final r = math.Random(i * 53 + 7);
    return _Petal(
      x: r.nextDouble(),
      size: 7.0 + r.nextDouble() * 9.0,        // bigger, more visible
      speed: 0.2 + r.nextDouble() * 0.07,      // slower = more graceful
      phase: r.nextDouble(),
      swing: 0.018 + r.nextDouble() * 0.025,    // gentle sway
      tilt: r.nextDouble() * math.pi * 2,
      color: _leafColor(i, r),
    );
  });

  static Color _leafColor(int i, math.Random r) {
    // Palette: lavender shades + a hint of blush
    const colors = [
      Color(0xFFc3b1e1), // main lavender
      Color(0xFFb09ddb), // deeper lavender
      Color(0xFFd4c5ea), // soft lavender
      Color(0xFFa98fd4), // violet lavender
      Color(0xFFe0d4f2), // very soft lavender
      Color(0xFFcdbde8), // mid lavender
    ];
    return colors[i % colors.length];
  }

  _PetalParticlePainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in _petals) {
      final progress = (t * p.speed + p.phase) % 1.0;

      // Fall from top to bottom (not rise)
      final yPos = progress * (size.height + 40) - 20;
      final xPos = (p.x + math.sin(progress * math.pi * 2.5 + p.phase * 5) * p.swing) * size.width;

      // Fade in at top, fade out at bottom
      final opacity = (math.sin(progress * math.pi) * 0.65).clamp(0.0, 0.65);
      if (opacity < 0.02) continue;

      final paint = Paint()
        ..color = p.color.withOpacity(opacity)
        ..style = PaintingStyle.fill;

      final strokePaint = Paint()
        ..color = p.color.withOpacity(opacity * 0.4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.5;

      // Tumble as they fall
      final tumble = p.tilt + progress * math.pi * 3;

      canvas.save();
      canvas.translate(xPos, yPos);
      canvas.rotate(tumble);

      // Draw lavender leaf
      _drawLavenderLeaf(canvas, paint, strokePaint, p.size);

      canvas.restore();
    }
  }

  /// A proper elongated lavender leaf shape with a center vein
  void _drawLavenderLeaf(
      Canvas canvas, Paint fill, Paint stroke, double s) {
    final path = Path();

    // Elongated oval leaf — pointed top and bottom
    path.moveTo(0, -s);                                          // tip top
    path.cubicTo(s * 0.45, -s * 0.5, s * 0.45, s * 0.5, 0, s); // right curve
    path.cubicTo(-s * 0.45, s * 0.5, -s * 0.45, -s * 0.5, 0, -s); // left curve
    path.close();

    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);

    // Center vein line
    final veinPaint = Paint()
      ..color = fill.color.withOpacity(fill.color.opacity * 0.6)
      ..strokeWidth = 0.6
      ..style = PaintingStyle.stroke;

    canvas.drawLine(Offset(0, -s * 0.8), Offset(0, s * 0.8), veinPaint);

    // 2 small side veins for realism
    final sideVein = Paint()
      ..color = fill.color.withOpacity(fill.color.opacity * 0.35)
      ..strokeWidth = 0.4
      ..style = PaintingStyle.stroke;

    canvas.drawLine(Offset(0, -s * 0.2), Offset(s * 0.3, -s * 0.05), sideVein);
    canvas.drawLine(Offset(0, -s * 0.2), Offset(-s * 0.3, -s * 0.05), sideVein);
    canvas.drawLine(Offset(0, s * 0.2), Offset(s * 0.3, s * 0.35), sideVein);
    canvas.drawLine(Offset(0, s * 0.2), Offset(-s * 0.3, s * 0.35), sideVein);
  }

  @override
  bool shouldRepaint(_PetalParticlePainter old) => old.t != t;
}

class _Petal {
  final double x, size, speed, phase, swing, tilt;
  final Color color;
  const _Petal({
    required this.x,
    required this.size,
    required this.speed,
    required this.phase,
    required this.swing,
    required this.tilt,
    required this.color,
  });
}

// ── Pulse dots ─────────────────────────────────────────────────────────────────
class _PulseDots extends StatefulWidget {
  const _PulseDots();

  @override
  State<_PulseDots> createState() => _PulseDotsState();
}

class _PulseDotsState extends State<_PulseDots>
    with SingleTickerProviderStateMixin {
  late AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, __) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(3, (i) {
          final phase = i / 3.0;
          final v = (_c.value - phase + 1.0) % 1.0;
          final scale = 0.6 + 0.4 * math.sin(v * math.pi);
          final opacity = 0.3 + 0.7 * math.sin(v * math.pi);
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Transform.scale(
              scale: scale,
              child: Container(
                width: 5,
                height: 5,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFc3b1e1).withOpacity(opacity),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}