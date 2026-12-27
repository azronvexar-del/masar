import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../home.dart';

/// Masar splash screen: navy night gradient, white logo, tagline and a
/// detailed Cairo skyline — lit buildings, a mosque and minaret, the
/// Cairo Tower lattice, a metro train crossing in front and Nile
/// reflections along the bottom.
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
            colors: [Color(0xFF0D4296), Color(0xFF072054), Color(0xFF04163A)],
          ),
        ),
        child: Stack(
          children: [
            const Positioned.fill(
              child: CustomPaint(painter: _StarsPainter()),
            ),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: CustomPaint(
                size: Size(double.infinity, 360),
                painter: _CairoNightPainter(),
              ),
            ),
            SafeArea(
              child: Align(
                alignment: const Alignment(0, -0.42),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'images/masar_logo_white.png',
                      width: MediaQuery.of(context).size.width * 0.72,
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Your Journey, Your Way.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.4,
                      ),
                    ),
                    const SizedBox(height: 30),
                    const SizedBox(
                      width: 26,
                      height: 26,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor: AlwaysStoppedAnimation(Colors.white70),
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

class _StarsPainter extends CustomPainter {
  const _StarsPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final random = math.Random(7);
    for (var i = 0; i < 90; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height * 0.55;
      final paint = Paint()
        ..color = Colors.white.withValues(alpha: 0.25 + random.nextDouble() * 0.5);
      canvas.drawCircle(Offset(x, y), random.nextBool() ? 1 : 1.6, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Layered night skyline with lit windows, mosque, Cairo Tower, metro
/// train and water reflections. Drawn in a 540-wide design space and
/// scaled to the screen width.
class _CairoNightPainter extends CustomPainter {
  const _CairoNightPainter();

  static const _near = Color(0xFF06183E);
  static const _far = Color(0xFF103A7A);
  static const _window = Color(0xFFFFD68C);
  static const _red = Color(0xFFE53935);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 540;
    canvas.save();
    canvas.scale(scale);
    final h = size.height / scale;
    final base = h - 160; // skyline ground line
    final random = math.Random(11);

    void building(double x, double w, double height, Color color,
        {double windowAlpha = 0.8}) {
      canvas.drawRect(
        Rect.fromLTWH(x, base - height, w, height),
        Paint()..color = color,
      );
      final cols = math.max(1, (w / 16).floor());
      final rows = math.max(1, (height / 24).floor());
      for (var c = 0; c < cols; c++) {
        for (var r = 0; r < rows; r++) {
          if (random.nextDouble() < 0.42) {
            canvas.drawRect(
              Rect.fromLTWH(x + 6 + c * 16, base - height + 10 + r * 24, 6, 9),
              Paint()
                ..color = _window.withValues(
                    alpha: windowAlpha * (0.45 + random.nextDouble() * 0.55)),
            );
          }
        }
      }
    }

    // Far building layer.
    var x = -10.0;
    while (x < 540) {
      final w = 34 + random.nextDouble() * 30;
      building(x, w, 90 + random.nextDouble() * 140, _far, windowAlpha: 0.45);
      x += w + 2 + random.nextDouble() * 8;
    }

    final nearPaint = Paint()..color = _near;

    // Mosque with dome and arched lit windows.
    canvas.drawRect(Rect.fromLTWH(18, base - 95, 132, 95), nearPaint);
    canvas.drawArc(
      Rect.fromCircle(center: Offset(84, base - 95), radius: 50),
      math.pi,
      math.pi,
      true,
      nearPaint,
    );
    canvas.drawRect(Rect.fromLTWH(82, base - 190, 4, 32), nearPaint);
    canvas.drawCircle(
        const Offset(84, 0) + Offset(0, base - 193), 5, Paint()..color = _window);
    for (var wx = 34.0; wx < 140; wx += 22) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(wx, base - 66, 11, 44), const Radius.circular(5)),
        Paint()..color = _window.withValues(alpha: 0.85),
      );
    }

    // Minaret.
    const mx = 168.0;
    canvas.drawRect(Rect.fromLTWH(mx - 7, base - 235, 14, 235), nearPaint);
    canvas.drawRect(Rect.fromLTWH(mx - 13, base - 205, 26, 13), nearPaint);
    final minaretTip = Path()
      ..moveTo(mx - 11, base - 235)
      ..lineTo(mx, base - 282)
      ..lineTo(mx + 11, base - 235)
      ..close();
    canvas.drawPath(minaretTip, nearPaint);
    canvas.drawCircle(Offset(mx, base - 288), 4, Paint()..color = _window);
    canvas.drawRect(
      Rect.fromLTWH(mx - 3, base - 180, 6, 30),
      Paint()..color = _window.withValues(alpha: 0.9),
    );

    // Mid buildings.
    building(196, 52, 150, _near);
    building(252, 40, 108, _near);
    building(296, 58, 178, _near);

    // Cairo Tower with lattice, lit deck and lotus crown.
    const tx = 408.0;
    final topY = base - 296;
    final tower = Path()
      ..moveTo(tx - 34, base)
      ..lineTo(tx - 13, topY + 60)
      ..lineTo(tx + 13, topY + 60)
      ..lineTo(tx + 34, base)
      ..close();
    canvas.drawPath(tower, nearPaint);
    final lattice = Paint()
      ..color = const Color(0xFF4682D2).withValues(alpha: 0.65)
      ..strokeWidth = 2;
    for (var i = 0; i < 9; i++) {
      final t0 = i / 9;
      final t1 = (i + 1) / 9;
      final y0 = base - (base - topY - 60) * t0;
      final y1 = base - (base - topY - 60) * t1;
      final w0 = 34 - 21 * t0;
      final w1 = 34 - 21 * t1;
      canvas.drawLine(Offset(tx - w0, y0), Offset(tx + w1, y1), lattice);
      canvas.drawLine(Offset(tx + w0, y0), Offset(tx - w1, y1), lattice);
    }
    canvas.drawOval(
        Rect.fromLTWH(tx - 30, topY + 18, 60, 48), nearPaint);
    canvas.drawRect(
      Rect.fromLTWH(tx - 24, topY + 40, 48, 18),
      Paint()..color = _window.withValues(alpha: 0.95),
    );
    for (var i = -2; i <= 2; i++) {
      final petal = Path()
        ..moveTo(tx + i * 11 - 5, topY + 26)
        ..lineTo(tx + i * 13, topY - 14)
        ..lineTo(tx + i * 11 + 5, topY + 26)
        ..close();
      canvas.drawPath(petal, nearPaint);
    }
    canvas.drawRect(Rect.fromLTWH(tx - 2, topY - 34, 4, 24), nearPaint);
    canvas.drawCircle(Offset(tx, topY - 39), 5, Paint()..color = _red);

    building(452, 46, 132, _near);
    building(502, 48, 190, _near);

    // Ground and Nile reflections.
    canvas.drawRect(
      Rect.fromLTWH(0, base, 540, h - base),
      Paint()..color = const Color(0xFF04102A),
    );
    for (var i = 0; i < 130; i++) {
      final rx = random.nextDouble() * 514;
      final ry = base + 46 + random.nextDouble() * (h - base - 54);
      final len = 8 + random.nextDouble() * 22;
      final colors = [_window, const Color(0xFF78B4FF), Colors.white];
      canvas.drawLine(
        Offset(rx, ry),
        Offset(rx + len, ry),
        Paint()
          ..color = colors[random.nextInt(3)]
              .withValues(alpha: 0.15 + random.nextDouble() * 0.3)
          ..strokeWidth = 2,
      );
    }

    // Metro track and train with lit windows and headlight.
    final trackY = base + 34;
    canvas.drawRect(Rect.fromLTWH(0, trackY, 540, 5),
        Paint()..color = const Color(0xFF0A1E46));
    for (var sx = 6.0; sx < 540; sx += 26) {
      canvas.drawRect(Rect.fromLTWH(sx, trackY + 5, 12, 5),
          Paint()..color = const Color(0xFF0A1E46));
    }
    const trainX = 84.0;
    const trainW = 356.0;
    const trainH = 56.0;
    final ty = trackY - trainH;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Rect.fromLTWH(trainX, ty, trainW, trainH), const Radius.circular(12)),
      Paint()..color = const Color(0xFF081C44),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Rect.fromLTWH(trainX, ty + trainH - 12, trainW, 12),
          const Radius.circular(6)),
      Paint()..color = _red,
    );
    for (var i = 0; i < 9; i++) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(trainX + 18 + i * 37, ty + 12, 24, 20),
            const Radius.circular(4)),
        Paint()..color = const Color(0xFFFFE0A0).withValues(alpha: 0.95),
      );
    }
    final beam = Path()
      ..moveTo(trainX + trainW, ty + 34)
      ..lineTo(540, ty + 8)
      ..lineTo(540, trackY + 16)
      ..close();
    canvas.drawPath(
        beam, Paint()..color = const Color(0xFFFFECB4).withValues(alpha: 0.16));
    canvas.drawCircle(Offset(trainX + trainW - 10, ty + 34), 6,
        Paint()..color = const Color(0xFFFFF0BE));

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
