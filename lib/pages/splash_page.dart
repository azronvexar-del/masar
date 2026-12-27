import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../home.dart';

/// Masar splash screen: navy gradient, white logo, tagline, Cairo
/// skyline silhouette and the red/white wave from the brand artwork.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 2600), () {
      Get.offAll(() => Home());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0B3D91), Color(0xFF072054), Color(0xFF04163D)],
          ),
        ),
        child: Stack(
          children: [
            // Cairo skyline silhouette along the bottom.
            const Positioned(
              left: 0,
              right: 0,
              bottom: 70,
              child: CustomPaint(
                size: Size(double.infinity, 150),
                painter: _SkylinePainter(),
              ),
            ),
            // Red / white brand wave.
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: CustomPaint(
                size: Size(double.infinity, 110),
                painter: _WavePainter(),
              ),
            ),
            SafeArea(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'images/masar_logo_white.png',
                      width: MediaQuery.of(context).size.width * 0.72,
                    ),
                    const SizedBox(height: 26),
                    const Text(
                      'Your Journey, Your Way.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.4,
                      ),
                    ),
                    const SizedBox(height: 34),
                    const SizedBox(
                      width: 26,
                      height: 26,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor: AlwaysStoppedAnimation(Colors.white70),
                      ),
                    ),
                    const SizedBox(height: 150),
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

/// Simple domes, minarets and the Cairo Tower as one silhouette.
class _SkylinePainter extends CustomPainter {
  const _SkylinePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF0A2E6E);
    final w = size.width;
    final h = size.height;
    final base = h;

    void building(double x, double width, double height) {
      canvas.drawRect(Rect.fromLTWH(x, base - height, width, height), paint);
    }

    void dome(double centerX, double radius, double height) {
      canvas.drawRect(
        Rect.fromLTWH(centerX - radius, base - height, radius * 2, height),
        paint,
      );
      canvas.drawArc(
        Rect.fromCircle(center: Offset(centerX, base - height), radius: radius),
        3.14159,
        3.14159,
        true,
        paint,
      );
      canvas.drawRect(
        Rect.fromLTWH(centerX - 1.5, base - height - radius - 16, 3, 16),
        paint,
      );
    }

    void minaret(double x, double height) {
      canvas.drawRect(Rect.fromLTWH(x - 4, base - height, 8, height), paint);
      final tip = Path()
        ..moveTo(x - 8, base - height)
        ..lineTo(x, base - height - 26)
        ..lineTo(x + 8, base - height)
        ..close();
      canvas.drawPath(tip, paint);
      canvas.drawRect(
        Rect.fromLTWH(x - 9, base - height * 0.62, 18, 5),
        paint,
      );
    }

    building(0, w * 0.10, h * 0.34);
    minaret(w * 0.13, h * 0.72);
    dome(w * 0.24, w * 0.075, h * 0.40);
    building(w * 0.33, w * 0.09, h * 0.28);
    minaret(w * 0.45, h * 0.82);
    dome(w * 0.56, w * 0.09, h * 0.46);
    building(w * 0.67, w * 0.08, h * 0.30);

    // Cairo Tower.
    final towerX = w * 0.82;
    final tower = Path()
      ..moveTo(towerX - 13, base)
      ..quadraticBezierTo(towerX - 5, base - h * 0.55, towerX - 8, base - h * 0.86)
      ..lineTo(towerX + 8, base - h * 0.86)
      ..quadraticBezierTo(towerX + 5, base - h * 0.55, towerX + 13, base)
      ..close();
    canvas.drawPath(tower, paint);
    canvas.drawRect(
      Rect.fromLTWH(towerX - 1.5, base - h * 0.86 - 22, 3, 22),
      paint,
    );

    building(w * 0.90, w * 0.10, h * 0.38);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _WavePainter extends CustomPainter {
  const _WavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final white = Path()
      ..moveTo(0, h * 0.45)
      ..quadraticBezierTo(w * 0.35, h * 0.05, w * 0.68, h * 0.42)
      ..quadraticBezierTo(w * 0.86, h * 0.62, w, h * 0.55)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(white, Paint()..color = Colors.white);

    final red = Path()
      ..moveTo(0, h * 0.62)
      ..quadraticBezierTo(w * 0.35, h * 0.22, w * 0.68, h * 0.58)
      ..quadraticBezierTo(w * 0.86, h * 0.78, w, h * 0.70)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(red, Paint()..color = const Color(0xFFE53935));

    final navy = Path()
      ..moveTo(0, h * 0.82)
      ..quadraticBezierTo(w * 0.40, h * 0.45, w * 0.72, h * 0.76)
      ..quadraticBezierTo(w * 0.88, h * 0.92, w, h * 0.86)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(navy, Paint()..color = const Color(0xFF072054));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
