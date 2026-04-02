import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2, milliseconds: 500), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    });
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const _SplashBackground(),
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 2),
                const _SplashBrandingIcon(),
                const SizedBox(height: 26),
                Text(
                  'مغسلة واش',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.tajawal(
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    color: AppColors.white,
                    letterSpacing: 0.5,
                    height: 1.15,
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.45),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                ),
                const Spacer(flex: 5),
                const SizedBox(
                  width: 38,
                  height: 38,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.8,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'جاري التحميل...',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.tajawal(
                    color: Colors.white.withValues(alpha: 0.88),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 28 + bottomInset),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// أيقونة فقط (بدون صور): شكل تطبيق حديث + غسيل سيارة + ماء ولمعان.
class _SplashBrandingIcon extends StatelessWidget {
  const _SplashBrandingIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 158,
      height: 158,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withValues(alpha: 0.26),
            Colors.white.withValues(alpha: 0.06),
          ],
        ),
        border: Border.all(
          width: 1.5,
          color: Colors.white.withValues(alpha: 0.42),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.2),
            blurRadius: 22,
            offset: const Offset(0, -2),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 30,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(38),
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Positioned(
              top: 16,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.water_drop_rounded,
                    size: 18,
                    color: Colors.white.withValues(alpha: 0.88),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    Icons.water_drop_rounded,
                    size: 24,
                    color: Colors.white.withValues(alpha: 0.95),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    Icons.water_drop_rounded,
                    size: 16,
                    color: Colors.white.withValues(alpha: 0.82),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.local_car_wash_rounded,
              size: 88,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            Positioned(
              left: 18,
              bottom: 38,
              child: Icon(
                Icons.auto_awesome,
                size: 20,
                color: Colors.white.withValues(alpha: 0.95),
              ),
            ),
            Positioned(
              right: 20,
              bottom: 42,
              child: Icon(
                Icons.auto_awesome,
                size: 15,
                color: Colors.white.withValues(alpha: 0.78),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// خلفية كاملة: إضاءة مركزية + تغميق نحو الحواف والأسفل.
class _SplashBackground extends StatelessWidget {
  const _SplashBackground();

  static const Color _centerLight = Color(0xFF1E3A5C);
  static const Color _mid = Color(0xFF12243D);
  static const Color _edge = Color(0xFF070F1A);
  static const Color _bottomDeep = Color(0xFF02060C);

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0, -0.28),
              radius: 1.05,
              colors: [
                _centerLight,
                _mid,
                _edge,
              ],
              stops: const [0.0, 0.48, 1.0],
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0, 0.85),
              radius: 1.35,
              colors: [
                Colors.transparent,
                _bottomDeep.withValues(alpha: 0.55),
              ],
              stops: const [0.35, 1.0],
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                _bottomDeep.withValues(alpha: 0.75),
              ],
              stops: const [0.55, 1.0],
            ),
          ),
        ),
      ],
    );
  }
}
