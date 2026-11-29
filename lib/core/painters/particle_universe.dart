import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';

/// Cursor-responsive obsidian particle field with emerging architectural grid.
class ParticleUniverse extends StatefulWidget {
  const ParticleUniverse({
    super.key,
    this.pointerNormalized = Offset.zero,
    this.gridOpacity = 1.0,
    this.particleDensity = 1.0,
  });

  final Offset pointerNormalized;
  final double gridOpacity;
  final double particleDensity;

  @override
  State<ParticleUniverse> createState() => _ParticleUniverseState();
}

class _ParticleUniverseState extends State<ParticleUniverse>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_ParticleSeed> _seeds;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 26),
    )..repeat();

    final rng = math.Random(42);
    _seeds = List.generate(96, (i) {
      return _ParticleSeed(
        x: rng.nextDouble(),
        y: rng.nextDouble(),
        depth: 0.25 + rng.nextDouble() * 0.75,
        radius: 0.9 + rng.nextDouble() * 1.6,
        phase: rng.nextDouble() * math.pi * 2,
        speed: 0.4 + rng.nextDouble() * 0.8,
        isAccent: i % 9 == 0,
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final reduceMotion = ResponsiveLayout.reduceMotion(context);
    final maxCount = isMobile ? 36 : 96;
    final activeCount =
        (maxCount * widget.particleDensity.clamp(0.0, 1.0)).round();

    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _ParticleUniversePainter(
              seeds: _seeds.take(activeCount).toList(growable: false),
              time: reduceMotion ? 0.0 : _controller.value * math.pi * 2,
              pointer: isMobile ? Offset.zero : widget.pointerNormalized,
              gridOpacity: widget.gridOpacity,
              connectDistance: isMobile ? 0.0 : 105.0,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _ParticleSeed {
  const _ParticleSeed({
    required this.x,
    required this.y,
    required this.depth,
    required this.radius,
    required this.phase,
    required this.speed,
    required this.isAccent,
  });

  final double x;
  final double y;
  final double depth;
  final double radius;
  final double phase;
  final double speed;
  final bool isAccent;
}

class _ParticleUniversePainter extends CustomPainter {
  _ParticleUniversePainter({
    required this.seeds,
    required this.time,
    required this.pointer,
    required this.gridOpacity,
    required this.connectDistance,
  });

  final List<_ParticleSeed> seeds;
  final double time;
  final Offset pointer;
  final double gridOpacity;
  final double connectDistance;

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Emerging architectural hairline grid
    if (gridOpacity > 0.01) {
      final gridPaint = Paint()
        ..color = ArchitectureColors.gridLine
            .withValues(alpha: 0.055 * gridOpacity)
        ..strokeWidth = 1;

      const step = 88.0;
      final shiftX = pointer.dx * 10;
      final shiftY = pointer.dy * 10;

      for (double x = (shiftX % step); x < size.width; x += step) {
        canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
      }
      for (double y = (shiftY % step); y < size.height; y += step) {
        canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
      }
    }

    // 2. Compute projected particle positions
    final positions = List<Offset>.generate(seeds.length, (i) {
      final s = seeds[i];
      final driftX = math.sin(time * s.speed + s.phase) * 14 * s.depth;
      final driftY = math.cos(time * s.speed * 0.8 + s.phase) * 14 * s.depth;
      final px = s.x * size.width + driftX + pointer.dx * 28 * s.depth;
      final py = s.y * size.height + driftY + pointer.dy * 22 * s.depth;
      return Offset(px, py);
    });

    // 3. Subtle architectural constellation links on desktop
    if (connectDistance > 0 && seeds.length > 1) {
      final linePaint = Paint()..strokeWidth = 0.65;
      final maxDistSq = connectDistance * connectDistance;
      for (int i = 0; i < positions.length; i++) {
        final a = positions[i];
        for (int j = i + 1; j < positions.length; j++) {
          final b = positions[j];
          final dx = a.dx - b.dx;
          final dy = a.dy - b.dy;
          final dSq = dx * dx + dy * dy;
          if (dSq < maxDistSq) {
            final alpha = (1.0 - math.sqrt(dSq) / connectDistance) * 0.14;
            linePaint.color =
                ArchitectureColors.electricBlueSoft.withValues(alpha: alpha);
            canvas.drawLine(a, b, linePaint);
          }
        }
      }
    }

    // 4. Draw particles
    final dotPaint = Paint();
    for (int i = 0; i < seeds.length; i++) {
      final s = seeds[i];
      dotPaint.color = s.isAccent
          ? ArchitectureColors.electricBlueSoft.withValues(alpha: 0.72 * s.depth)
          : ArchitectureColors.metallicSilver.withValues(alpha: 0.42 * s.depth);
      canvas.drawCircle(positions[i], s.radius, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _ParticleUniversePainter oldDelegate) {
    return oldDelegate.time != time ||
        oldDelegate.pointer != pointer ||
        oldDelegate.gridOpacity != gridOpacity ||
        oldDelegate.seeds.length != seeds.length;
  }
}
