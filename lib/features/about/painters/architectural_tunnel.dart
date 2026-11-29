import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';

/// Abstract dimensional wireframe tunnel driven by scroll progress [0..1].
class ArchitecturalTunnel extends StatelessWidget {
  const ArchitecturalTunnel({
    super.key,
    required this.progress,
  });

  final double progress;

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    return RepaintBoundary(
      child: CustomPaint(
        painter: _TunnelPainter(
          progress: ResponsiveLayout.reduceMotion(context) ? 0.35 : progress,
          frameCount: isMobile ? 8 : 14,
        ),
        size: Size.infinite,
      ),
    );
  }
}

class _TunnelPainter extends CustomPainter {
  _TunnelPainter({required this.progress, required this.frameCount});

  final double progress;
  final int frameCount;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.5);
    final maxW = size.width * 0.92;
    final maxH = size.height * 0.86;

    // Perspective vanishing lines
    final guidePaint = Paint()
      ..color = ArchitectureColors.gridLine.withValues(alpha: 0.08)
      ..strokeWidth = 1;

    final corners = [
      Offset(0, 0),
      Offset(size.width, 0),
      Offset(size.width, size.height),
      Offset(0, size.height),
    ];
    for (final c in corners) {
      canvas.drawLine(center, c, guidePaint);
    }

    // Moving light paths along perspective diagonals
    final lightPaint = Paint()
      ..color = ArchitectureColors.electricBlueSoft.withValues(alpha: 0.35)
      ..strokeWidth = 1.4;
    final pulse = (progress * 3.0) % 1.0;
    for (final c in corners) {
      final p1 = Offset.lerp(center, c, (pulse * 0.85).clamp(0.0, 1.0))!;
      final p2 = Offset.lerp(center, c, (pulse * 0.85 + 0.12).clamp(0.0, 1.0))!;
      canvas.drawLine(p1, p2, lightPaint);
    }

    // Receding wireframe architectural frames
    final framePaint = Paint()..style = PaintingStyle.stroke;
    for (int i = 0; i < frameCount; i++) {
      final rawDepth = ((i / frameCount) + progress * 1.8) % 1.0;
      final depth = rawDepth * rawDepth; // perspective acceleration
      final w = 40 + maxW * depth;
      final h = 28 + maxH * depth;
      final rect = Rect.fromCenter(center: center, width: w, height: h);

      final isHighlight = i % 4 == 0;
      framePaint
        ..strokeWidth = isHighlight ? 1.2 : 0.8
        ..color = (isHighlight
                ? ArchitectureColors.electricBlueSoft
                : ArchitectureColors.metallicSilver)
            .withValues(alpha: (depth * 0.32).clamp(0.02, 0.32));

      canvas.drawRect(rect, framePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _TunnelPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.frameCount != frameCount;
  }
}
