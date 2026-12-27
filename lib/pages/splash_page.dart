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

    // Pyramids of Giza behind the skyline.
    void pyramid(double left, double apexX, double apexY, double right,
        Color light, Color shade) {
      final lit = Path()
        ..moveTo(left, base)
        ..lineTo(apexX, apexY)
        ..lineTo(right, base)
        ..close();
      canvas.drawPath(lit, Paint()..color = light);
      final shaded = Path()
        ..moveTo(apexX, apexY)
        ..lineTo(right, base)
        ..lineTo(apexX, base)
        ..close();
      canvas.drawPath(shaded, Paint()..color = shade);
    }

    pyramid(-36, 52, base - 176, 140, const Color(0xFF16488A),
        const Color(0xFF103870));
    pyramid(70, 128, base - 118, 186, const Color(0xFF123E78),
        const Color(0xFF0D3060));

    // Mohamed Ali Mosque: citadel wall, central dome, semi-domes,
    // corner turrets and the twin Ottoman pencil minarets.
    final citadel = Path()
      ..moveTo(96, base)
      ..lineTo(128, base - 42)
      ..lineTo(330, base - 42)
      ..lineTo(356, base)
      ..close();
    canvas.drawPath(citadel, nearPaint);
    canvas.drawRect(Rect.fromLTWH(150, base - 118, 156, 78), nearPaint);
    canvas.drawArc(
      Rect.fromCircle(center: Offset(228, base - 158), radius: 50),
      3.14159,
      3.14159,
      true,
      nearPaint,
    );
    canvas.drawRect(Rect.fromLTWH(226, base - 232, 4, 32), nearPaint);
    canvas.drawCircle(Offset(228, base - 236), 6, Paint()..color = _window);
    for (final cx in [168.0, 288.0]) {
      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, base - 128), radius: 30),
        3.14159,
        3.14159,
        true,
        nearPaint,
      );
      canvas.drawRect(Rect.fromLTWH(cx - 2, base - 172, 4, 20), nearPaint);
      canvas.drawCircle(Offset(cx, base - 176), 4, Paint()..color = _window);
    }
    for (final cx in [150.0, 306.0]) {
      canvas.drawRect(Rect.fromLTWH(cx - 9, base - 150, 18, 110), nearPaint);
      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, base - 163), radius: 13),
        3.14159,
        3.14159,
        true,
        nearPaint,
      );
    }
    for (var wx = 166.0; wx < 292; wx += 24) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(wx, base - 104, 12, 48), const Radius.circular(6)),
        Paint()..color = _window.withValues(alpha: 0.85),
      );
    }
    for (final mx in [132.0, 324.0]) {
      canvas.drawRect(Rect.fromLTWH(mx - 6, base - 252, 12, 212), nearPaint);
      canvas.drawRect(Rect.fromLTWH(mx - 11, base - 196, 22, 12), nearPaint);
      canvas.drawRect(Rect.fromLTWH(mx - 11, base - 140, 22, 12), nearPaint);
      final tip = Path()
        ..moveTo(mx - 9, base - 252)
        ..lineTo(mx, base - 308)
        ..lineTo(mx + 9, base - 252)
        ..close();
      canvas.drawPath(tip, nearPaint);
      canvas.drawCircle(Offset(mx, base - 314), 4, Paint()..color = _window);
      canvas.drawRect(
        Rect.fromLTWH(mx - 2, base - 232, 4, 24),
        Paint()..color = _window.withValues(alpha: 0.9),
      );
    }

    building(352, 34, 96, _near);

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

    // Metro track and train: clear side profile with cab windshield,
    // doors, lit windows, bogies and rails.
    final trackY = base + 40;
    canvas.drawRect(Rect.fromLTWH(0, trackY, 540, 4),
        Paint()..color = const Color(0xFF788CAF));
    canvas.drawRect(Rect.fromLTWH(0, trackY + 12, 540, 3),
        Paint()..color = const Color(0xFF465A7D));
    for (var sx = 4.0; sx < 540; sx += 30) {
      canvas.drawRect(Rect.fromLTWH(sx, trackY + 4, 16, 8),
          Paint()..color = const Color(0xFF102248));
    }
    const trainX = 58.0;
    const trainW = 402.0;
    const trainH = 74.0;
    final ty = trackY - trainH - 10;
    const body = Color(0xFF102A5C);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(trainX, ty, trainW - 34, trainH),
          const Radius.circular(14)),
      Paint()..color = body,
    );
    final nose = Path()
      ..moveTo(trainX + trainW - 52, ty)
      ..lineTo(trainX + trainW - 6, ty + 30)
      ..lineTo(trainX + trainW - 2, ty + trainH)
      ..lineTo(trainX + trainW - 52, ty + trainH)
      ..close();
    canvas.drawPath(nose, Paint()..color = body);
    // Roof and AC units.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
          Rect.fromLTWH(trainX + 8, ty - 8, trainW - 78, 12),
          const Radius.circular(6)),
      Paint()..color = const Color(0xFF0A1E46),
    );
    for (final ax in [trainX + 60, trainX + 180, trainX + 290]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(ax, ty - 15, 54, 11), const Radius.circular(5)),
        Paint()..color = const Color(0xFF183670),
      );
    }
    // Red stripe.
    canvas.drawRect(
        Rect.fromLTWH(trainX, ty + trainH - 22, trainW - 8, 10),
        Paint()..color = _red);
    // Cab windshield.
    final windshield = Path()
      ..moveTo(trainX + trainW - 46, ty + 10)
      ..lineTo(trainX + trainW - 14, ty + 32)
      ..lineTo(trainX + trainW - 12, ty + 44)
      ..lineTo(trainX + trainW - 46, ty + 44)
      ..close();
    canvas.drawPath(windshield, Paint()..color = const Color(0xFFBEE1FF));
    // Side windows and double doors.
    var wx = trainX + 18;
    for (var i = 0; i < 7; i++) {
      if (i == 1 || i == 4) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(Rect.fromLTWH(wx, ty + 12, 34, trainH - 26),
              const Radius.circular(5)),
          Paint()
            ..color = const Color(0xFF78A5E1)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3,
        );
        canvas.drawLine(Offset(wx + 17, ty + 12),
            Offset(wx + 17, ty + trainH - 14),
            Paint()
              ..color = const Color(0xFF78A5E1)
              ..strokeWidth = 3);
        for (final dx in [4.0, 20.0]) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(Rect.fromLTWH(wx + dx, ty + 17, 10, 21),
                const Radius.circular(3)),
            Paint()..color = const Color(0xFFFFE0A0),
          );
        }
        wx += 48;
      } else {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(wx, ty + 14, 30, 26), const Radius.circular(5)),
          Paint()..color = const Color(0xFFFFE0A0),
        );
        wx += 44;
      }
    }
    // Headlight beam and lights.
    final beam = Path()
      ..moveTo(trainX + trainW - 8, ty + trainH - 28)
      ..lineTo(540, ty + 18)
      ..lineTo(540, trackY + 18)
      ..close();
    canvas.drawPath(
        beam, Paint()..color = const Color(0xFFFFECB4).withValues(alpha: 0.16));
    canvas.drawCircle(Offset(trainX + trainW - 12, ty + trainH - 28), 6,
        Paint()..color = const Color(0xFFFFF4C8));
    canvas.drawCircle(Offset(trainX + trainW - 15, ty + trainH - 11), 5,
        Paint()..color = _red);
    // Bogies and wheels.
    for (final bx in [trainX + 34, trainX + 190, trainX + trainW - 78]) {
      canvas.drawRect(Rect.fromLTWH(bx, trackY - 14, 52, 10),
          Paint()..color = const Color(0xFF061028));
      for (final cx in [bx + 12, bx + 40]) {
        canvas.drawCircle(Offset(cx, trackY - 4), 8,
            Paint()..color = const Color(0xFF1E2430));
        canvas.drawCircle(
            Offset(cx, trackY - 4),
            8,
            Paint()
              ..color = const Color(0xFF96A5BE)
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2);
      }
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
