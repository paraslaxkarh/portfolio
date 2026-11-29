import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/app_theme.dart';
import 'package:portfolio/core/responsive/responsive.dart';

/// Abstract 3D-inspired orbital wireframe and floating particles using CustomPainter.
class FloatingElements extends StatefulWidget {
  const FloatingElements({
    super.key,
    this.pointerOffset = Offset.zero,
    this.size = 380,
  });

  final Offset pointerOffset;
  final double size;

  @override
  State<FloatingElements> createState() => _FloatingElementsState();
}

class _FloatingElementsState extends State<FloatingElements>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 22),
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
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return CustomPaint(
              painter: _Orbital3DPainter(
                progress: reduceMotion ? 0.15 : _controller.value,
                pointer: widget.pointerOffset,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Orbital3DPainter extends CustomPainter {
  _Orbital3DPainter({required this.progress, required this.pointer});

  final double progress;
  final Offset pointer;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(
      size.width / 2 + pointer.dx * 16,
      size.height / 2 + pointer.dy * 16,
    );
    final baseRadius = size.shortestSide * 0.34;
    final angle = progress * 2 * math.pi;

    // Outer subtle halo
    final haloPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.electricBlue.withValues(alpha: 0.14),
          AppColors.violet.withValues(alpha: 0.06),
          Colors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: center, radius: baseRadius * 1.4));
    canvas.drawCircle(center, baseRadius * 1.4, haloPaint);

    // Draw 3 tilted 3D-like orbital rings
    _drawTiltedRing(
      canvas,
      center: center,
      radiusX: baseRadius,
      radiusY: baseRadius * 0.36,
      rotation: angle * 0.4 + pointer.dx * 0.25,
      color: AppColors.electricBlue.withValues(alpha: 0.55),
      strokeWidth: 1.4,
    );

    _drawTiltedRing(
      canvas,
      center: center,
      radiusX: baseRadius * 0.92,
      radiusY: baseRadius * 0.42,
      rotation: -angle * 0.3 + 1.05 + pointer.dy * 0.25,
      color: AppColors.violet.withValues(alpha: 0.5),
      strokeWidth: 1.2,
    );

    _drawTiltedRing(
      canvas,
      center: center,
      radiusX: baseRadius * 0.78,
      radiusY: baseRadius * 0.32,
      rotation: angle * 0.5 + 2.1,
      color: AppColors.cyan.withValues(alpha: 0.35),
      strokeWidth: 1.0,
    );

    // Core glowing sphere
    final corePaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.3, -0.3),
        colors: [
          Colors.white.withValues(alpha: 0.9),
          AppColors.electricBlueLight.withValues(alpha: 0.7),
          AppColors.violet.withValues(alpha: 0.3),
          Colors.transparent,
        ],
        stops: const [0.0, 0.25, 0.65, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: baseRadius * 0.22));
    canvas.drawCircle(center, baseRadius * 0.22, corePaint);

    // Orbiting nodes
    for (int i = 0; i < 6; i++) {
      final nodeAngle = angle + (i * math.pi / 3);
      final orbitR = baseRadius * (0.65 + (i % 3) * 0.18);
      final nx = center.dx + math.cos(nodeAngle) * orbitR;
      final ny = center.dy + math.sin(nodeAngle * 1.2) * orbitR * 0.48;
      final nodeColor = i.isEven ? AppColors.electricBlueLight : AppColors.violetLight;
      canvas.drawCircle(
        Offset(nx, ny),
        i.isEven ? 3.2 : 2.4,
        Paint()..color = nodeColor.withValues(alpha: 0.85),
      );
    }
  }

  void _drawTiltedRing(
    Canvas canvas, {
    required Offset center,
    required double radiusX,
    required double radiusY,
    required double rotation,
    required Color color,
    required double strokeWidth,
  }) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);
    final rect = Rect.fromCenter(
      center: Offset.zero,
      width: radiusX * 2,
      height: radiusY * 2,
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..shader = SweepGradient(
        colors: [
          color.withValues(alpha: 0.05),
          color,
          color.withValues(alpha: 0.15),
          color,
          color.withValues(alpha: 0.05),
        ],
      ).createShader(rect);
    canvas.drawOval(rect, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _Orbital3DPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.pointer != pointer;
  }
}
