import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:weather/core/utils/app_colors.dart';

class SplashWavePainter extends CustomPainter {
  SplashWavePainter({
    required this.animationValue,
    required this.waveColor,
    required this.secondWaveColor,
  });

  final double animationValue;
  final Color waveColor;
  final Color secondWaveColor;

  @override
  void paint(Canvas canvas, Size size) {
    _drawWave(
      canvas: canvas,
      size: size,
      color: secondWaveColor,
      offsetY: size.height * 0.68,
      phase: animationValue * 2 * math.pi,
      amplitude: 16,
      frequency: 1.6,
    );
    _drawWave(
      canvas: canvas,
      size: size,
      color: waveColor,
      offsetY: size.height * 0.74,
      phase: animationValue * 2 * math.pi + 1.4,
      amplitude: 22,
      frequency: 1.2,
    );
    _drawWave(
      canvas: canvas,
      size: size,
      color: AppColors.whiteColor.withValues(alpha: 0.18),
      offsetY: size.height * 0.80,
      phase: animationValue * 2 * math.pi + 2.6,
      amplitude: 14,
      frequency: 2.0,
    );
  }

  void _drawWave({
    required Canvas canvas,
    required Size size,
    required Color color,
    required double offsetY,
    required double phase,
    required double amplitude,
    required double frequency,
  }) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()..moveTo(0, offsetY);

    for (double x = 0; x <= size.width; x += 1) {
      final normalized = x / size.width;
      final y = offsetY +
          amplitude *
              math.sin(normalized * frequency * 2 * math.pi + phase);
      path.lineTo(x, y);
    }

    path
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant SplashWavePainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}

class SplashWaveBackground extends StatelessWidget {
  const SplashWaveBackground({
    super.key,
    required this.animation,
    this.compact = false,
  });

  final Animation<double> animation;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: compact
                  ? const [
                      Color(0xFF1B4F8A),
                      Color(0xFF3B7DD8),
                      Color(0xFF7EB6F0),
                    ]
                  : const [
                      Color(0xFF0D2B4A),
                      Color(0xFF1B4F8A),
                      Color(0xFF4A90E2),
                      Color(0xFF8EC8F8),
                    ],
            ),
          ),
        ),
        AnimatedBuilder(
          animation: animation,
          builder: (context, _) {
            return CustomPaint(
              painter: SplashWavePainter(
                animationValue: animation.value,
                waveColor: AppColors.mainColor.withValues(alpha: 0.65),
                secondWaveColor:
                    AppColors.secondaryColor.withValues(alpha: 0.40),
              ),
              size: Size.infinite,
            );
          },
        ),
      ],
    );
  }
}
