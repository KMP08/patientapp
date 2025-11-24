// lib/screens/splash_screen.dart
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import '../design/tokens.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String route = '/';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashState();
}

class _SplashState extends State<SplashScreen> with TickerProviderStateMixin {
  late final PageController _page = PageController();
  int _index = 0;

  // floating icons
  late final AnimationController a1 = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  )..repeat();
  late final AnimationController a2 = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  )..repeat();
  late final AnimationController a3 = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 5),
  )..repeat();
  late final AnimationController a4 = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 8),
  )..repeat();
  late final AnimationController a5 = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 5),
  )..repeat();

  @override
  void dispose() {
    _page.dispose();
    a1.dispose();
    a2.dispose();
    a3.dispose();
    a4.dispose();
    a5.dispose();
    super.dispose();
  }

  void _complete() =>
      Navigator.pushReplacementNamed(context, LoginScreen.route);

  void _next() {
    if (_index < _slides.length - 1) {
      _page.nextPage(
        duration: const Duration(milliseconds: 520),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _complete();
    }
  }

  final List<_Slide> _slides = const [
    _Slide(
      "Welcome to BHMCI Care",
      "Your trusted companion throughout your pregnancy journey with Bubukal Highway Maternity Clinic.",
      LucideIcons.heart,
      [AppColors.primary, AppColors.accent],
    ),
    _Slide(
      "Track Your Baby's Growth",
      "Monitor milestones, growth charts, and important developments week by week.",
      LucideIcons.baby,
      [AppColors.secondary, AppColors.primary],
    ),
    _Slide(
      "Never Miss an Appointment",
      "Smart reminders and calendar integration keep you on track with your prenatal care.",
      LucideIcons.calendar,
      [AppColors.accent, AppColors.secondary],
    ),
    _Slide(
      "AI-Powered Support",
      "Get personalized recommendations and 24/7 support from our intelligent assistant.",
      LucideIcons.messageCircle,
      [AppColors.primary, AppColors.muted],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // bg gradient: from-primary to-secondary
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.secondary],
          ),
        ),
        child: Stack(
          children: [
            // floating bg icons
            _Float(
              a1,
              const Offset(0.15, 0.18),
              dy: -20,
              rot: 15,
              child: _bgIcon(LucideIcons.heart, 24, .30),
            ),
            _Float(
              a2,
              const Offset(0.90, 0.25),
              dx: -10,
              dy: 30,
              scl: -.2,
              delay: .25,
              child: _bgIcon(LucideIcons.baby, 20, .25),
            ),
            _Float(
              a3,
              const Offset(0.10, 0.72),
              dx: 15,
              dy: -15,
              rot: -10,
              delay: .4,
              child: _bgIcon(LucideIcons.calendar, 22, .20),
            ),
            _Float(
              a4,
              const Offset(0.85, 0.60),
              dy: 25,
              rot: 360,
              scl: .2,
              delay: .1,
              child: _bgIcon(LucideIcons.messageCircle, 18, .35),
            ),
            _Float(
              a5,
              const Offset(0.05, 0.50),
              dx: 8,
              dy: -10,
              delay: .3,
              child: _bgIcon(LucideIcons.heart, 16, .40),
            ),

            // pageview with parallax transitions
            AnimatedBuilder(
              animation: _page,
              builder: (_, __) {
                final page = _page.hasClients && _page.page != null
                    ? _page.page!
                    : _index * 1.0;
                return SafeArea(
                  child: PageView.builder(
                    controller: _page,
                    itemCount: _slides.length,
                    onPageChanged: (i) => setState(() => _index = i),
                    itemBuilder: (_, i) =>
                        _SlidePage(slide: _slides[i], index: i, page: page),
                  ),
                );
              },
            ),

            // dots + buttons
            SafeArea(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(_slides.length, (i) {
                          final active = i == _index;
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 260),
                            curve: Curves.easeOutCubic,
                            width: active ? 24 : 8,
                            height: 8,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(active ? 1 : .55),
                              borderRadius: BorderRadius.circular(999),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: _complete,
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                            child: const Text('Skip'),
                          ),
                          TextButton.icon(
                            onPressed: _next,
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppColors.primary,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                              shape: const StadiumBorder(),
                              textStyle: AppText.button,
                            ),
                            icon: const Icon(
                              LucideIcons.chevronRight,
                              size: 16,
                            ),
                            label: Text(
                              _index == _slides.length - 1
                                  ? 'Get Started'
                                  : 'Next',
                              style: AppText.button,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _bgIcon(IconData i, double s, double op) => Opacity(
    opacity: op,
    child: Icon(i, size: s, color: Colors.white),
  );
}

// Slide with parallax + fade (title/desc slide from right; circle bouncy)
class _SlidePage extends StatelessWidget {
  const _SlidePage({
    required this.slide,
    required this.index,
    required this.page,
  });
  final _Slide slide;
  final int index;
  final double page;

  @override
  Widget build(BuildContext context) {
    final delta = (page - index); // 0 = focused; -1 left; +1 right
    final width = MediaQuery.of(context).size.width;
    // parallax: circle moves slightly opposite to swipe; text slides more
    final iconTx = -delta * width * 0.15;
    final textTx = -delta * width * 0.35;
    final fade = (1.0 - delta.abs()).clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Transform.translate(
            offset: Offset(iconTx, 0),
            child: _BouncyCircle(
              gradient: slide.gradient,
              child: Icon(slide.icon, size: 64, color: Colors.white),
            ),
          ),
          const SizedBox(height: 24),
          Opacity(
            opacity: fade,
            child: Transform.translate(
              offset: Offset(textTx, 0),
              child: Column(
                children: [
                  Text(
                    slide.title,
                    textAlign: TextAlign.center,
                    style: AppText.splashTitle,
                  ),
                  const SizedBox(height: 12),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 360),
                    child: Text(
                      slide.description,
                      textAlign: TextAlign.center,
                      style: AppText.splashBody,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 96),
        ],
      ),
    );
  }
}

class _BouncyCircle extends StatefulWidget {
  const _BouncyCircle({required this.gradient, required this.child});
  final List<Color> gradient;
  final Widget child;

  @override
  State<_BouncyCircle> createState() => _BouncyCircleState();
}

class _BouncyCircleState extends State<_BouncyCircle>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, __) {
        final t = _c.value;
        final dy = math.sin(t * math.pi * 2) * 6;
        final sc = 1 + math.sin(t * math.pi * 2) * .03;
        return Transform.translate(
          offset: Offset(0, dy),
          child: Transform.scale(
            scale: sc,
            child: Container(
              width: 128,
              height: 128,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: widget.gradient,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 18,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Center(child: widget.child),
            ),
          ),
        );
      },
    );
  }
}

class _Float extends StatelessWidget {
  const _Float(
    this.ctrl,
    this.start, {
    required this.child,
    this.dx = 0,
    this.dy = 0,
    this.scl = 0,
    this.rot = 0,
    this.delay = 0,
    super.key,
  });
  final AnimationController ctrl;
  final Offset start;
  final double dx, dy, scl, rot, delay;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: ctrl,
      builder: (_, __) {
        final t = (ctrl.value + delay) % 1.0;
        final size = MediaQuery.of(context).size;
        final x = start.dx * size.width + math.sin(t * math.pi * 2) * dx;
        final y = start.dy * size.height + math.sin(t * math.pi * 2) * dy;
        final scale = 1 + math.sin(t * math.pi * 2) * scl;
        final angle = (rot != 0) ? (t * rot) * math.pi / 180 : 0.0;
        return Positioned(
          left: x,
          top: y,
          child: Transform.rotate(
            angle: angle,
            child: Transform.scale(scale: scale, child: child),
          ),
        );
      },
    );
  }
}

class _Slide {
  const _Slide(this.title, this.description, this.icon, this.gradient);
  final String title;
  final String description;
  final IconData icon;
  final List<Color> gradient;
}
