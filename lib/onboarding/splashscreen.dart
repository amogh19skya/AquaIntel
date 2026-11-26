import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // After splash animation, check Firebase auth state
    Timer(const Duration(seconds: 4), () {
      if (!mounted) return;

      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        // User is logged in → Home
        Navigator.pushReplacementNamed(context, AppRoutes.home);
      } else {
        // User is not logged in → Sign In
        Navigator.pushReplacementNamed(context, AppRoutes.signIn);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
final Color bgColor = AquaColors.bg;
final Color curveColor = AquaColors.bgSecondary;
final Color subtitleColor = AquaColors.textSecondary;

    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          // Top Background Arc Shape[cite: 1]
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: CustomPaint(
              size: Size(MediaQuery.of(context).size.width, 220),
              painter: TopCurvePainter(color: curveColor),
            ),
          ),

          // Central Content Layer[cite: 1]
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo or Custom Paint Logo[cite: 1]
                SizedBox(
                  width: 90,
                  height: 90,
                  child: CustomPaint(
                    painter: LogoPainter(color: AquaColors.textPrimary),
                  ),
                ),
                const SizedBox(height: 32),

                // App Name[cite: 1]
                Text(
                  'AquaIntel',
                  style: TextStyle(
                    color: AquaColors.textPrimary,
                    fontSize: 34,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 10),

                // Tagline[cite: 1]
                Text(
                  'Your smart management system',
                  style: TextStyle(
                    color: subtitleColor,
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Painter for Top Background Arc[cite: 1]
class TopCurvePainter extends CustomPainter {
  final Color color;

  TopCurvePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    path.lineTo(0, size.height * 0.4);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height * 0.4,
    );
    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant TopCurvePainter oldDelegate) => oldDelegate.color != color;
}

// Custom Painter for AquaIntel Logo[cite: 1]
class LogoPainter extends CustomPainter {
  final Color? color;

  LogoPainter({this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color ?? AquaColors.textPrimary
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;

    // Right Slanted Bar[cite: 1]
    final rightPath = Path()
      ..moveTo(w * 0.5, h * 0.1)
      ..lineTo(w * 0.82, h * 0.85)
      ..lineTo(w * 0.62, h * 0.85)
      ..close();
    canvas.drawPath(rightPath, paint);

    // Left Stepped Bar[cite: 1]
    final leftPath = Path()
      ..moveTo(w * 0.5, h * 0.1)
      ..lineTo(w * 0.38, h * 0.32)
      ..lineTo(w * 0.44, h * 0.32)
      ..lineTo(w * 0.33, h * 0.50)
      ..lineTo(w * 0.39, h * 0.50)
      ..lineTo(w * 0.26, h * 0.68)
      ..lineTo(w * 0.32, h * 0.68)
      ..lineTo(w * 0.18, h * 0.85)
      ..lineTo(w * 0.38, h * 0.85)
      ..close();
    canvas.drawPath(leftPath, paint);

    // Fish Crossbar Outline[cite: 1]
    final fishPath = Path()
      ..moveTo(w * 0.34, h * 0.82)
      ..quadraticBezierTo(w * 0.55, h * 0.62, w * 0.72, h * 0.78)
      ..quadraticBezierTo(w * 0.55, h * 0.94, w * 0.34, h * 0.82)
      ..close();
    canvas.drawPath(fishPath, paint);

    // Fish Eye Cutout
    final eyePaint = Paint()
      ..color = AquaColors.bg
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.64, h * 0.78), w * 0.025, eyePaint);
  }

  @override
  bool shouldRepaint(covariant LogoPainter oldDelegate) => oldDelegate.color != color;
}