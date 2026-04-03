import 'dart:math';
import 'package:flutter/material.dart';
import 'package:zyromate_app/features/leave/screen/leave_list_screen.dart';
import '../../../core/theme/app_colors.dart';

class LeaveSuccessScreen extends StatefulWidget {
  const LeaveSuccessScreen({super.key});

  @override
  State<LeaveSuccessScreen> createState() => _LeaveSuccessScreenState();
}

class _LeaveSuccessScreenState extends State<LeaveSuccessScreen>
    with TickerProviderStateMixin {
  late AnimationController _checkController;
  late AnimationController _contentController;
  late AnimationController _particleController;

  late Animation<double> _checkScale;
  late Animation<double> _checkOpacity;
  late Animation<double> _ringScale;
  late Animation<double> _ringOpacity;

  late Animation<Offset> _titleSlide;
  late Animation<double> _titleFade;
  late Animation<Offset> _subtitleSlide;
  late Animation<double> _subtitleFade;
  late Animation<Offset> _chipSlide;
  late Animation<double> _chipFade;
  late Animation<Offset> _btn1Slide;
  late Animation<double> _btn1Fade;
  late Animation<Offset> _btn2Slide;
  late Animation<double> _btn2Fade;

  late Animation<double> _particle;

  @override
  void initState() {
    super.initState();

    _checkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _contentController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    // Check circle
    _checkScale = CurvedAnimation(
      parent: _checkController,
      curve: Curves.elasticOut,
    );
    _checkOpacity = CurvedAnimation(
      parent: _checkController,
      curve: const Interval(0.0, 0.3, curve: Curves.easeIn),
    );

    // Ripple ring
    _ringScale = Tween<double>(begin: 0.6, end: 1.8).animate(
      CurvedAnimation(
        parent: _checkController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
      ),
    );
    _ringOpacity = Tween<double>(begin: 0.6, end: 0.0).animate(
      CurvedAnimation(
        parent: _checkController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
      ),
    );

    // Content stagger
    _titleSlide = _slideIn(_contentController, 0.0, 0.3);
    _titleFade = _fadeIn(_contentController, 0.0, 0.3);
    _subtitleSlide = _slideIn(_contentController, 0.15, 0.45);
    _subtitleFade = _fadeIn(_contentController, 0.15, 0.45);
    _chipSlide = _slideIn(_contentController, 0.3, 0.6);
    _chipFade = _fadeIn(_contentController, 0.3, 0.6);
    _btn1Slide = _slideIn(_contentController, 0.55, 0.85);
    _btn1Fade = _fadeIn(_contentController, 0.55, 0.85);
    _btn2Slide = _slideIn(_contentController, 0.7, 1.0);
    _btn2Fade = _fadeIn(_contentController, 0.7, 1.0);

    _particle = CurvedAnimation(
      parent: _particleController,
      curve: Curves.easeOut,
    );

    // Sequence
    _checkController.forward().then((_) {
      _contentController.forward();
      _particleController.forward();
    });
  }

  Animation<Offset> _slideIn(
      AnimationController ctrl, double start, double end) {
    return Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: ctrl,
      curve: Interval(start, end, curve: Curves.easeOutCubic),
    ));
  }

  Animation<double> _fadeIn(
      AnimationController ctrl, double start, double end) {
    return Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: ctrl,
        curve: Interval(start, end, curve: Curves.easeIn),
      ),
    );
  }

  @override
  void dispose() {
    _checkController.dispose();
    _contentController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFEAF2F1),
      body: SafeArea(
        child: Stack(
          children: [
            // ── Decorative background circles ──
            Positioned(
              top: -60,
              right: -60,
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF0F3D2E).withOpacity(0.06),
                ),
              ),
            ),
            Positioned(
              bottom: -40,
              left: -40,
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF0F3D2E).withOpacity(0.05),
                ),
              ),
            ),

            // ── Confetti particles ──
            AnimatedBuilder(
              animation: _particle,
              builder: (_, __) => CustomPaint(
                size: Size(size.width, size.height),
                painter: _ConfettiPainter(_particle.value),
              ),
            ),

            // ── Main content ──
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // ── Check circle with ripple ──
                    SizedBox(
                      width: 160,
                      height: 160,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Ripple ring
                          AnimatedBuilder(
                            animation: _checkController,
                            builder: (_, __) => Transform.scale(
                              scale: _ringScale.value,
                              child: Opacity(
                                opacity: _ringOpacity.value,
                                child: Container(
                                  width: 120,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: const Color(0xFF0F3D2E),
                                      width: 2.5,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // Check circle
                          ScaleTransition(
                            scale: _checkScale,
                            child: FadeTransition(
                              opacity: _checkOpacity,
                              child: Container(
                                width: 110,
                                height: 110,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color(0xFF0F3D2E),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF0F3D2E)
                                          .withOpacity(0.35),
                                      blurRadius: 28,
                                      spreadRadius: 2,
                                      offset: const Offset(0, 10),
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.check_rounded,
                                  color: Colors.white,
                                  size: 56,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    // ── "Leave Applied!" ──
                    SlideTransition(
                      position: _titleSlide,
                      child: FadeTransition(
                        opacity: _titleFade,
                        child: const Text(
                          "Leave Applied!",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0A2E20),
                            letterSpacing: -0.5,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ── Subtitle ──
                    SlideTransition(
                      position: _subtitleSlide,
                      child: FadeTransition(
                        opacity: _subtitleFade,
                        child: Text(
                          "Your leave request has been\nsubmitted successfully.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey.shade600,
                            height: 1.6,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ── Status chip ──
                    SlideTransition(
                      position: _chipSlide,
                      child: FadeTransition(
                        opacity: _chipFade,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: const Color(0xFF0F3D2E).withOpacity(0.2),
                              width: 1.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFF0B429),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                "Pending Approval",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF0F3D2E),
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 44),

                    // ── Back to Dashboard ──
                    SlideTransition(
                      position: _btn1Slide,
                      child: FadeTransition(
                        opacity: _btn1Fade,
                        child: SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0F3D2E),
                              elevation: 0,
                              shadowColor: const Color(0xFF0F3D2E)
                                  .withOpacity(0.4),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () => Navigator.of(context)
                                .popUntil((route) => route.isFirst),
                            child: const Text(
                              "Back to Dashboard",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // ── View Leave List ──
                    SlideTransition(
                      position: _btn2Slide,
                      child: FadeTransition(
                        opacity: _btn2Fade,
                        child: SizedBox(
                          width: double.infinity,
                          height: 54,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                color: const Color(0xFF0F3D2E).withOpacity(0.5),
                                width: 1.2,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            onPressed: () => Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const LeaveListScreen()),
                            ),
                            child: const Text(
                              "View Leave List",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF0F3D2E),
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Confetti Particle Painter ──
class _ConfettiPainter extends CustomPainter {
  final double progress;

  _ConfettiPainter(this.progress);

  static final List<_Particle> _particles = List.generate(22, (i) {
    final rand = Random(i * 37);
    return _Particle(
      x: rand.nextDouble(),
      startY: 0.25 + rand.nextDouble() * 0.2,
      size: 4.0 + rand.nextDouble() * 5,
      color: _particleColors[i % _particleColors.length],
      speed: 0.4 + rand.nextDouble() * 0.6,
      angle: -pi / 2 + (rand.nextDouble() - 0.5) * pi * 1.2,
    );
  });

  static const List<Color> _particleColors = [
    Color(0xFF0F3D2E),
    Color(0xFF1A6B50),
    Color(0xFF4CAF82),
    Color(0xFFF0B429),
    Color(0xFFFFD700),
    Color(0xFF80CBC4),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in _particles) {
      final t = (progress * p.speed).clamp(0.0, 1.0);
      final opacity = (1.0 - t * 1.2).clamp(0.0, 1.0);
      if (opacity <= 0) continue;

      final dx = size.width * p.x + cos(p.angle) * t * 180;
      final dy = size.height * p.startY +
          sin(p.angle) * t * 180 +
          t * t * 200; // gravity

      final paint = Paint()
        ..color = p.color.withOpacity(opacity * 0.85)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(dx, dy);
      canvas.rotate(t * pi * 3);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
              center: Offset.zero, width: p.size, height: p.size * 0.55),
          const Radius.circular(1.5),
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.progress != progress;
}

class _Particle {
  final double x;
  final double startY;
  final double size;
  final Color color;
  final double speed;
  final double angle;

  const _Particle({
    required this.x,
    required this.startY,
    required this.size,
    required this.color,
    required this.speed,
    required this.angle,
  });
}