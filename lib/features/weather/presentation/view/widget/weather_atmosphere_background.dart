import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mood.dart';

class WeatherAtmosphereBackground extends StatefulWidget {
  const WeatherAtmosphereBackground({
    super.key,
    required this.mood,
    this.child,
  });

  final WeatherMood mood;
  final Widget? child;

  @override
  State<WeatherAtmosphereBackground> createState() =>
      _WeatherAtmosphereBackgroundState();
}

class _WeatherAtmosphereBackgroundState
    extends State<WeatherAtmosphereBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(gradient: widget.mood.gradient),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                painter: _AtmospherePainter(
                  mood: widget.mood.type,
                  progress: _controller.value,
                  glow: widget.mood.glow,
                ),
              );
            },
          ),
          if (widget.child != null) widget.child!,
        ],
      ),
    );
  }
}

class _AtmospherePainter extends CustomPainter {
  _AtmospherePainter({
    required this.mood,
    required this.progress,
    required this.glow,
  });

  final WeatherMoodType mood;
  final double progress;
  final Color glow;

  @override
  void paint(Canvas canvas, Size size) {
    switch (mood) {
      case WeatherMoodType.rain:
      case WeatherMoodType.storm:
        _paintRain(canvas, size, mood == WeatherMoodType.storm);
        break;
      case WeatherMoodType.snow:
        _paintSnow(canvas, size);
        break;
      case WeatherMoodType.hot:
      case WeatherMoodType.clear:
        _paintSunGlow(canvas, size);
        break;
      case WeatherMoodType.cloudy:
        _paintClouds(canvas, size);
        break;
      case WeatherMoodType.mist:
        _paintMist(canvas, size);
        break;
      case WeatherMoodType.night:
        _paintStars(canvas, size);
        break;
    }
  }

  void _paintMist(Canvas canvas, Size size) {
    final drift = math.sin(progress * 2 * math.pi) * 20;
    final layers = [
      (Offset(size.width * 0.2 + drift, size.height * 0.25), size.width * 0.45),
      (Offset(size.width * 0.75 - drift, size.height * 0.35), size.width * 0.5),
      (Offset(size.width * 0.5, size.height * 0.55 + drift * 0.4), size.width * 0.55),
      (Offset(size.width * 0.15, size.height * 0.7), size.width * 0.4),
    ];

    for (final layer in layers) {
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [
            Colors.white.withValues(alpha: 0.22),
            Colors.white.withValues(alpha: 0.06),
            Colors.transparent,
          ],
        ).createShader(Rect.fromCircle(center: layer.$1, radius: layer.$2));
      canvas.drawCircle(layer.$1, layer.$2, paint);
    }
  }

  void _paintRain(Canvas canvas, Size size, bool heavy) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: heavy ? 0.45 : 0.30)
      ..strokeWidth = heavy ? 2 : 1.4
      ..strokeCap = StrokeCap.round;

    final count = heavy ? 90 : 55;
    final random = math.Random(42);
    for (var i = 0; i < count; i++) {
      final x = random.nextDouble() * size.width;
      final speed = 0.35 + random.nextDouble() * 0.65;
      final yBase = random.nextDouble() * size.height;
      final y = (yBase + progress * size.height * speed) % size.height;
      final len = heavy ? 18.0 : 12.0;
      canvas.drawLine(Offset(x, y), Offset(x - 3, y + len), paint);
    }
  }

  void _paintSnow(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.85);
    final random = math.Random(7);
    for (var i = 0; i < 60; i++) {
      final x = (random.nextDouble() * size.width +
              math.sin(progress * 2 * math.pi + i) * 12) %
          size.width;
      final y =
          (random.nextDouble() * size.height + progress * size.height * 0.4) %
              size.height;
      final r = 1.5 + random.nextDouble() * 2.5;
      canvas.drawCircle(Offset(x, y), r, paint);
    }
  }

  void _paintSunGlow(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.78, size.height * 0.18);
    final radius = size.shortestSide * (0.18 + 0.02 * math.sin(progress * 2 * math.pi));
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          glow.withValues(alpha: 0.55),
          glow.withValues(alpha: 0.15),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius * 2.2));
    canvas.drawCircle(center, radius * 2.2, paint);
    canvas.drawCircle(
      center,
      radius * 0.55,
      Paint()..color = Colors.white.withValues(alpha: 0.85),
    );
  }

  void _paintClouds(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.18);
    final drift = progress * size.width * 0.15;
    _cloud(canvas, Offset(size.width * 0.2 + drift % size.width, size.height * 0.2), 40, paint);
    _cloud(canvas, Offset(size.width * 0.65 - drift % size.width, size.height * 0.28), 55, paint);
  }

  void _cloud(Canvas canvas, Offset c, double r, Paint paint) {
    canvas.drawCircle(c, r, paint);
    canvas.drawCircle(c.translate(-r * 0.7, 8), r * 0.7, paint);
    canvas.drawCircle(c.translate(r * 0.65, 10), r * 0.75, paint);
  }

  void _paintStars(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.8);
    final random = math.Random(99);
    for (var i = 0; i < 40; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height * 0.55;
      final twinkle = 0.4 + 0.6 * ((math.sin(progress * 2 * math.pi + i) + 1) / 2);
      canvas.drawCircle(
        Offset(x, y),
        1.2 + random.nextDouble(),
        paint..color = Colors.white.withValues(alpha: twinkle),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _AtmospherePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.mood != mood;
  }
}
