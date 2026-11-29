import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/app_theme.dart';
import 'package:portfolio/core/responsive/responsive.dart';

/// Ambient animated gradient orbs with optional desktop pointer parallax.
class AnimatedGradientBackground extends StatefulWidget {
  const AnimatedGradientBackground({
    super.key,
    this.pointerOffset = Offset.zero,
    this.intensity = 1.0,
  });

  final Offset pointerOffset;
  final double intensity;

  @override
  State<AnimatedGradientBackground> createState() =>
      _AnimatedGradientBackgroundState();
}

class _AnimatedGradientBackgroundState extends State<AnimatedGradientBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 16),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = Responsive.reduceMotion(context);
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final phase = reduceMotion ? 0.0 : _controller.value * 2 * math.pi;
          return CustomPaint(
            painter: _GradientOrbPainter(
              phase: phase,
              pointerOffset: widget.pointerOffset,
              intensity: widget.intensity,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _GradientOrbPainter extends CustomPainter {
  _GradientOrbPainter({
    required this.phase,
    required this.pointerOffset,
    required this.intensity,
  });

  final double phase;
  final Offset pointerOffset;
  final double intensity;

  @override
  void paint(Canvas canvas, Size size) {
    final px = pointerOffset.dx * 36;
    final py = pointerOffset.dy * 36;

    // Electric blue primary orb
    final blueCenter = Offset(
      size.width * (0.28 + 0.06 * math.sin(phase)) + px,
      size.height * (0.32 + 0.05 * math.cos(phase * 0.8)) + py,
    );
    _drawOrb(
      canvas,
      center: blueCenter,
      radius: size.longestSide * 0.42,
      color: AppColors.electricBlue.withValues(alpha: 0.16 * intensity),
    );

    // Subtle violet secondary orb
    final violetCenter = Offset(
      size.width * (0.74 + 0.05 * math.cos(phase * 0.9)) - px * 0.8,
      size.height * (0.58 + 0.06 * math.sin(phase * 1.1)) - py * 0.8,
    );
    _drawOrb(
      canvas,
      center: violetCenter,
      radius: size.longestSide * 0.38,
      color: AppColors.violet.withValues(alpha: 0.14 * intensity),
    );

    // Subtle cyan top-right accent
    final cyanCenter = Offset(
      size.width * (0.62 + 0.04 * math.sin(phase * 1.3)) + px * 0.5,
      size.height * (0.20 + 0.04 * math.cos(phase)) + py * 0.5,
    );
    _drawOrb(
      canvas,
      center: cyanCenter,
      radius: size.longestSide * 0.25,
      color: AppColors.cyan.withValues(alpha: 0.07 * intensity),
    );
  }

  void _drawOrb(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required Color color,
  }) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [color, color.withValues(alpha: 0.0)],
        stops: const [0.0, 1.0],
      ).createShader(rect);
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant _GradientOrbPainter oldDelegate) {
    return oldDelegate.phase != phase ||
        oldDelegate.pointerOffset != pointerOffset ||
        oldDelegate.intensity != intensity;
  }
}
