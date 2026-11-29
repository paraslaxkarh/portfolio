import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';

/// Architectural wireframe prism & dimensional coordinate lattice.
class AwakeningLatticeVisual extends StatefulWidget {
  const AwakeningLatticeVisual({
    super.key,
    this.pointer = Offset.zero,
    this.size = 420,
  });

  final Offset pointer;
  final double size;

  @override
  State<AwakeningLatticeVisual> createState() => _AwakeningLatticeVisualState();
}

class _AwakeningLatticeVisualState extends State<AwakeningLatticeVisual>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 24),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = ResponsiveLayout.reduceMotion(context);
    return RepaintBoundary(
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return CustomPaint(
              painter: _ArchitecturalLatticePainter(
                phase: reduceMotion ? 0.4 : _controller.value * math.pi * 2,
                pointer: widget.pointer,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ArchitecturalLatticePainter extends CustomPainter {
  _ArchitecturalLatticePainter({
    required this.phase,
    required this.pointer,
  });

  final double phase;
  final Offset pointer;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(
      size.width / 2 + pointer.dx * 14,
      size.height / 2 + pointer.dy * 14,
    );
    final r = size.shortestSide * 0.34;

    final framePaint = Paint()
      ..color = ArchitectureColors.hairlineBright
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final accentPaint = Paint()
      ..color = ArchitectureColors.electricBlueSoft.withValues(alpha: 0.65)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    // Outer architectural crosshair ring
    canvas.drawCircle(center, r * 1.18, framePaint);

    // 3D-projected rotating wireframe cube/octahedron planes
    final yaw = phase * 0.55 + pointer.dx * 0.45;
    final pitch = 0.45 + pointer.dy * 0.35;

    final vertices = <Offset>[];
    for (int i = 0; i < 8; i++) {
      final x = (i & 1) == 0 ? -1.0 : 1.0;
      final y = (i & 2) == 0 ? -1.0 : 1.0;
      final z = (i & 4) == 0 ? -1.0 : 1.0;

      // Rotate around Y
      final rx = x * math.cos(yaw) - z * math.sin(yaw);
      final rz = x * math.sin(yaw) + z * math.cos(yaw);
      // Rotate around X
      final ry = y * math.cos(pitch) - rz * math.sin(pitch);
      final pz = y * math.sin(pitch) + rz * math.cos(pitch);

      final perspective = 1.0 / (1.0 - pz * 0.24);
      vertices.add(
        Offset(
          center.dx + rx * r * 0.56 * perspective,
          center.dy + ry * r * 0.56 * perspective,
        ),
      );
    }

    const edges = [
      [0, 1], [1, 3], [3, 2], [2, 0], // back face
      [4, 5], [5, 7], [7, 6], [6, 4], // front face
      [0, 4], [1, 5], [2, 6], [3, 7], // connectors
    ];

    for (final e in edges) {
      canvas.drawLine(
        vertices[e[0]],
        vertices[e[1]],
        e[0] >= 4 && e[1] >= 4 ? accentPaint : framePaint,
      );
    }

    // Precision vertex nodes
    final nodePaint = Paint()..color = ArchitectureColors.warmWhite;
    for (int i = 0; i < vertices.length; i++) {
      canvas.drawCircle(vertices[i], i >= 4 ? 2.4 : 1.6, nodePaint);
    }

    // Coordinate axes ticks
    final tickPaint = Paint()
      ..color = ArchitectureColors.mutedSteel.withValues(alpha: 0.45)
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(center.dx - r * 1.32, center.dy),
      Offset(center.dx - r * 1.18, center.dy),
      tickPaint,
    );
    canvas.drawLine(
      Offset(center.dx + r * 1.18, center.dy),
      Offset(center.dx + r * 1.32, center.dy),
      tickPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ArchitecturalLatticePainter oldDelegate) {
    return oldDelegate.phase != phase || oldDelegate.pointer != pointer;
  }
}
