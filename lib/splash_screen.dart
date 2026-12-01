import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'onboard1_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progressController;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    Future<void>.delayed(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => const Onboard1Screen(),
        ),
      );
    });
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final height = constraints.maxHeight;

          return Stack(
            fit: StackFit.expand,
            children: [
              CustomPaint(
                painter: _SplashLandscapePainter(),
                size: Size(width, height),
              ),
              const Positioned(
                top: 11,
                left: 25,
                right: 18,
                child: _SplashStatusBar(),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: height * 0.49 - 150,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 178,
                      height: 178,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: CustomPaint(
                        size: const Size(158, 158),
                        painter: _SplashFridgePainter(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Freeze\nReminder',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 43,
                        height: 0.88,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1.8,
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: height * 0.68,
                left: (width - 128) / 2,
                child: AnimatedBuilder(
                  animation: _progressController,
                  builder: (context, child) {
                    return Container(
                      width: 128,
                      height: 7,
                      decoration: BoxDecoration(
                        color: const Color(0xFFDFE1DC),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: 28 + (_progressController.value * 10),
                        height: 7,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 190,
                child: CustomPaint(
                  painter: _SplashBottomLandscapePainter(),
                  size: Size(width, 190),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SplashStatusBar extends StatelessWidget {
  const _SplashStatusBar();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '9:41',
          style: TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
        Row(
          children: [
            Icon(Icons.signal_cellular_alt, size: 15, color: Colors.black),
            SizedBox(width: 6),
            Icon(Icons.wifi, size: 15, color: Colors.black),
            SizedBox(width: 6),
            Icon(Icons.battery_full, size: 17, color: Colors.black),
          ],
        ),
      ],
    );
  }
}

class _SplashFridgePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final outline = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(28, 18, 102, 122),
        const Radius.circular(22),
      ),
      outline,
    );
    canvas.drawLine(const Offset(28, 73), const Offset(130, 73), outline);
    canvas.drawLine(const Offset(112, 88), const Offset(112, 106), outline);

    final snow = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    const center = Offset(69, 47);
    canvas.drawLine(center.translate(0, -12), center.translate(0, 12), snow);
    canvas.drawLine(center.translate(-10, -6), center.translate(10, 6), snow);
    canvas.drawLine(center.translate(10, -6), center.translate(-10, 6), snow);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SplashLandscapePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawOval(
      Rect.fromLTWH(-75, -20, 230, 150),
      Paint()..color = const Color(0xFFDCEACB),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _SplashBottomLandscapePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final first = Path()
      ..moveTo(0, 155)
      ..cubicTo(58, 112, 107, 128, 153, 155)
      ..cubicTo(207, 188, 245, 121, 360, 81)
      ..lineTo(360, 190)
      ..lineTo(0, 190)
      ..close();
    canvas.drawPath(first, Paint()..color = const Color(0xFFDCEAC8));

    final second = Path()
      ..moveTo(0, 178)
      ..cubicTo(70, 128, 111, 154, 155, 166)
      ..cubicTo(230, 186, 265, 101, 360, 44)
      ..lineTo(360, 190)
      ..lineTo(0, 190)
      ..close();
    canvas.drawPath(second, Paint()..color = const Color(0xFFAEBD99));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
