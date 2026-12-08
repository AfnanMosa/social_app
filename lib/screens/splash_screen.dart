import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// عدّل هاد الاستيراد لما نبني شاشة اللوجن (الخطوة الجاية)
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // بعد 3 ثواني ننتقل لشاشة تسجيل الدخول
    _timer = Timer(const Duration(seconds: 3), _goToLogin);
  }

  void _goToLogin() {
    if (!mounted) return;
    // pushReplacement عشان المستخدم ما يرجع للسبلاش بزر الرجوع
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  void dispose() {
    _timer?.cancel(); // نلغي المؤقت لو انسكرت الشاشة قبل الـ 3 ثواني
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAD2DA),
      body: Stack(
        children: [
          // الدوائر الزخرفية (خلفية)
          Positioned.fill(
            child: CustomPaint(painter: _BackgroundPainter()),
          ),
          // اللوجو بالنص
          Center(
            child: SvgPicture.asset(
              'images/image/logo.svg',
              width: 125,
            ),
          ),
        ],
      ),
    );
  }
}

/// بيرسم الدوائر الأربعة حسب التصميم (الأبعاد الأصلية 393 × 852)
class _BackgroundPainter extends CustomPainter {
  static const _bg = Color(0xFFFAD2DA);
  static const _dark = Color(0xFF61132C);
  static const _rose = Color(0xFFC77373);

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 393;
    final sy = size.height / 852;

    Rect ellipse(double cx, double cy, double rx, double ry) =>
        Rect.fromCenter(
          center: Offset(cx * sx, cy * sy),
          width: rx * 2 * sx,
          height: ry * 2 * sy,
        );

    void ring(double cx, double cy, Color color) {
      // الحلقة الخارجية
      canvas.drawOval(ellipse(cx, cy, 148.5, 157.5), Paint()..color = color);
      // فراغ داخلي بلون الخلفية
      canvas.drawOval(ellipse(cx, cy, 88.5, 97.5), Paint()..color = _bg);
    }

    void dot(double cx, double cy, Color color) {
      canvas.drawOval(ellipse(cx, cy, 52.5, 52.5), Paint()..color = color);
    }

    // أعلى اليمين
    ring(364.5, 44.5, _dark);
    dot(392.5, -0.5, _dark);

    // أسفل اليسار
    ring(48.5, 802.5, _rose);
    dot(0.5, 851.5, _rose);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
