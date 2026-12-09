
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'start_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final AnimationController _ambientController;
  late final AnimationController _logoController;

  late final Animation<double> _logoOpacity;
  late final Animation<double> _logoScale;

  static const Color teal = Color(0xFF16B9B0);
  static const String logoPath = 'assets/vektor/logo.png';

  // Toplam açılış süresi.
  static const Duration splashDuration = Duration(seconds: 80);

  @override
  void initState() {
    super.initState();

    // Ana süre: ilerleme çubuğu ve ekran geçişi.
    _controller = AnimationController(
      vsync: this,
      duration: splashDuration,
    );

    // Arka plan hareketleri.
    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();

    // Logo animasyonu ayrı çalışır.
    // Önceki tasarımdaki yaklaşık 12 saniyelik görünme
    // süresini korur.
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    );

    _logoOpacity = CurvedAnimation(
      parent: _logoController,
      curve: const Interval(
        0.0,
        0.8,
        curve: Curves.easeOut,
      ),
    );

    _logoScale = Tween<double>(
      begin: 0.94,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: Curves.easeOutCubic,
      ),
    );

    _logoController.forward();

    // 80 saniye tamamlanınca StartPage açılır.
    _controller.forward().whenComplete(_openStartPage);
  }

  void _openStartPage() {
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, animation, secondaryAnimation) =>
            const StartPage(),
        transitionsBuilder: (_, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _ambientController.dispose();
    _logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF2F5),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final logoWidth = math.min(width * 0.82, 520.0);

            return Stack(
              fit: StackFit.expand,
              children: [
                // Sabit arka plan.
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment(0, -0.05),
                      radius: 1.2,
                      colors: [
                        Color(0xFFFFFFFF),
                        Color(0xFFF0F6F8),
                        Color(0xFFDDEBF0),
                      ],
                    ),
                  ),
                ),

                // Hareketli arka plan ayrı çizilir.
                // RepaintBoundary diğer alanların gereksiz
                // yeniden çizilmesini önlemeye yardımcı olur.
                RepaintBoundary(
                  child: CustomPaint(
                    painter: _TechnicalBackgroundPainter(
                      animation: _ambientController,
                    ),
                  ),
                ),

                // VEKTOR logosu.
                Center(
                  child: AnimatedBuilder(
                    animation: _logoController,
                    child: Container(
                      width: logoWidth,
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: teal.withOpacity(0.025),
                            blurRadius: 65,
                            spreadRadius: 12,
                          ),
                        ],
                      ),
                      child: Image.asset(
                        logoPath,
                        width: logoWidth,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) {
                          return const Text(
                            'VEKTOR',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF061D30),
                              fontSize: 36,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 7,
                            ),
                          );
                        },
                      ),
                    ),
                    builder: (context, child) {
                      return Opacity(
                        opacity: _logoOpacity.value,
                        child: Transform.scale(
                          scale: _logoScale.value,
                          child: child,
                        ),
                      );
                    },
                  ),
                ),

                // İlerleme çubuğu yalnızca kendi değeri değiştiğinde
                // güncellenir.
                Positioned(
                  bottom: 28,
                  left: width * 0.30,
                  right: width * 0.30,
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: _controller.value,
                          minHeight: 2,
                          backgroundColor:
                              const Color(0xFF061D30).withOpacity(0.10),
                          valueColor:
                              const AlwaysStoppedAnimation<Color>(teal),
                        ),
                      );
                    },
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

class _TechnicalBackgroundPainter extends CustomPainter {
  final Animation<double> animation;

  const _TechnicalBackgroundPainter({
    required this.animation,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;

    final pulse = (
      math.sin(progress * 2 * math.pi) + 1
    ) / 2;

    final glow = 0.10 + pulse * 0.12;

    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final radius = math.min(
      size.width,
      size.height,
    ) * 0.42;

    // Dairesel teknik çizgiler.
    final circlePaint = Paint()
      ..color = const Color(0xFF16B9B0).withOpacity(
        0.07 + glow * 0.15,
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (int i = 1; i <= 3; i++) {
      canvas.drawCircle(
        center,
        radius * i / 3,
        circlePaint,
      );
    }

    // Merkez çizgileri.
    final linePaint = Paint()
      ..color = const Color(0xFF061D30).withOpacity(0.035)
      ..strokeWidth = 1;

    canvas.drawLine(
      Offset(0, center.dy),
      Offset(size.width, center.dy),
      linePaint,
    );

    canvas.drawLine(
      Offset(center.dx, 0),
      Offset(center.dx, size.height),
      linePaint,
    );

    // Dönen işaretler.
    final markerPaint = Paint()
      ..color = const Color(0xFF16B9B0).withOpacity(0.48)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 4; i++) {
      final angle = i * math.pi / 2 +
          progress * 2 * math.pi;

      final start = center +
          Offset(
            math.cos(angle) * (radius + 8),
            math.sin(angle) * (radius + 8),
          );

      final end = center +
          Offset(
            math.cos(angle) * (radius + 20),
            math.sin(angle) * (radius + 20),
          );

      canvas.drawLine(
        start,
        end,
        markerPaint,
      );
    }
  }

  @override
  bool shouldRepaint(
    covariant _TechnicalBackgroundPainter oldDelegate,
  ) {
    return oldDelegate.animation != animation;
  }
}
