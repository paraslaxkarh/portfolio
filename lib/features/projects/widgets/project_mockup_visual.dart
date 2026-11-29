import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/app_theme.dart';
import 'package:portfolio/features/projects/models/project_model.dart';

/// Bespoke high-craft UI mockup presentation for each project.
class ProjectMockupVisual extends StatelessWidget {
  const ProjectMockupVisual({
    super.key,
    required this.project,
    this.isHovered = false,
    this.scrollProgress = 0.0,
  });

  final ProjectModel project;
  final bool isHovered;
  final double scrollProgress;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              project.accentColor.withValues(alpha: isHovered ? 0.22 : 0.14),
              AppColors.surface,
              project.secondaryColor.withValues(alpha: isHovered ? 0.18 : 0.09),
            ],
          ),
          border: Border.all(
            color: isHovered
                ? project.accentColor.withValues(alpha: 0.5)
                : AppColors.borderSubtle,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              // Ambient glow
              Positioned(
                top: -60,
                right: -60,
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        project.accentColor.withValues(alpha: 0.25),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              // Bespoke wireframe & device mockup
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: AnimatedScale(
                    duration: const Duration(milliseconds: 380),
                    curve: Curves.easeOutCubic,
                    scale: isHovered ? 1.03 : 1.0,
                    child: CustomPaint(
                      painter: _ProjectDevicePainter(
                        project: project,
                        shift: scrollProgress,
                      ),
                    ),
                  ),
                ),
              ),
              // Top-left watermark index
              Positioned(
                top: 20,
                left: 24,
                child: Text(
                  project.index,
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                        fontSize: 40,
                        color: Colors.white.withValues(alpha: 0.07),
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectDevicePainter extends CustomPainter {
  _ProjectDevicePainter({required this.project, required this.shift});

  final ProjectModel project;
  final double shift;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final phoneW = math.min(size.width * 0.48, 190.0);
    final phoneH = math.min(size.height * 0.86, 340.0);

    // Secondary floating card behind phone
    final cardRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(center.dx + phoneW * 0.42, center.dy + 16),
        width: phoneW * 0.86,
        height: phoneH * 0.52,
      ),
      const Radius.circular(18),
    );
    canvas.drawRRect(
      cardRect,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.04)
        ..style = PaintingStyle.fill,
    );
    canvas.drawRRect(
      cardRect,
      Paint()
        ..color = project.secondaryColor.withValues(alpha: 0.28)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    // Primary phone chassis
    final phoneRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(center.dx - phoneW * 0.14, center.dy),
        width: phoneW,
        height: phoneH,
      ),
      const Radius.circular(26),
    );
    canvas.drawRRect(
      phoneRect,
      Paint()..color = const Color(0xFF0A0A0F),
    );
    canvas.drawRRect(
      phoneRect,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );

    // Inner screen content tailored per visualKind
    final inner = Rect.fromLTWH(
      phoneRect.left + 12,
      phoneRect.top + 22,
      phoneW - 24,
      phoneH - 44,
    );

    // Dynamic header bar
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(inner.left + inner.width * 0.28, inner.top - 10, inner.width * 0.44, 5),
        const Radius.circular(4),
      ),
      Paint()..color = Colors.white.withValues(alpha: 0.18),
    );

    // Hero card inside phone
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(inner.left, inner.top + 8, inner.width, inner.height * 0.34),
        const Radius.circular(14),
      ),
      Paint()
        ..shader = LinearGradient(
          colors: [
            project.accentColor.withValues(alpha: 0.55),
            project.secondaryColor.withValues(alpha: 0.35),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(inner),
    );

    // Domain-specific motif
    switch (project.visualKind) {
      case ProjectVisualKind.posTerminal:
        _drawBars(canvas, inner, project.accentColor);
      case ProjectVisualKind.lmsPlatform:
        _drawProgressTracks(canvas, inner, project.accentColor);
      case ProjectVisualKind.ecommerce:
        _drawGridCards(canvas, inner, project.accentColor);
      case ProjectVisualKind.astrology:
        _drawKundliChart(canvas, inner, project.secondaryColor);
      case ProjectVisualKind.logistics:
      case ProjectVisualKind.onDemandService:
      case ProjectVisualKind.deliveryCourier:
        _drawRoutePath(canvas, inner, project.accentColor);
    }
  }

  void _drawBars(Canvas canvas, Rect inner, Color accent) {
    final baseY = inner.top + inner.height * 0.85;
    for (int i = 0; i < 5; i++) {
      final h = (26 + (i * 13) % 44).toDouble();
      final x = inner.left + 8 + i * (inner.width / 5.2);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, baseY - h, 14, h),
          const Radius.circular(4),
        ),
        Paint()..color = accent.withValues(alpha: 0.45 + i * 0.08),
      );
    }
  }

  void _drawProgressTracks(Canvas canvas, Rect inner, Color accent) {
    for (int i = 0; i < 3; i++) {
      final y = inner.top + inner.height * (0.50 + i * 0.14);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(inner.left, y, inner.width, 18),
          const Radius.circular(6),
        ),
        Paint()..color = Colors.white.withValues(alpha: 0.07),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(inner.left, y, inner.width * (0.4 + i * 0.2), 18),
          const Radius.circular(6),
        ),
        Paint()..color = accent.withValues(alpha: 0.55),
      );
    }
  }

  void _drawGridCards(Canvas canvas, Rect inner, Color accent) {
    final w = (inner.width - 10) / 2;
    for (int row = 0; row < 2; row++) {
      for (int col = 0; col < 2; col++) {
        final rect = Rect.fromLTWH(
          inner.left + col * (w + 10),
          inner.top + inner.height * 0.48 + row * (w * 0.88 + 10),
          w,
          w * 0.85,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, const Radius.circular(10)),
          Paint()..color = Colors.white.withValues(alpha: 0.08),
        );
      }
    }
  }

  void _drawKundliChart(Canvas canvas, Rect inner, Color accent) {
    final box = Rect.fromLTWH(
      inner.left + inner.width * 0.15,
      inner.top + inner.height * 0.50,
      inner.width * 0.7,
      inner.width * 0.7,
    );
    final p = Paint()
      ..color = accent.withValues(alpha: 0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawRect(box, p);
    canvas.drawLine(box.topLeft, box.bottomRight, p);
    canvas.drawLine(box.topRight, box.bottomLeft, p);
    final diamond = Path()
      ..moveTo(box.center.dx, box.top)
      ..lineTo(box.right, box.center.dy)
      ..lineTo(box.center.dx, box.bottom)
      ..lineTo(box.left, box.center.dy)
      ..close();
    canvas.drawPath(diamond, p);
  }

  void _drawRoutePath(Canvas canvas, Rect inner, Color accent) {
    final start = Offset(inner.left + 16, inner.top + inner.height * 0.82);
    final mid = Offset(inner.center.dx, inner.top + inner.height * 0.65);
    final end = Offset(inner.right - 16, inner.top + inner.height * 0.52);

    final path = Path()
      ..moveTo(start.dx, start.dy)
      ..quadraticBezierTo(mid.dx - 20, mid.dy + 20, mid.dx, mid.dy)
      ..quadraticBezierTo(mid.dx + 20, mid.dy - 20, end.dx, end.dy);

    canvas.drawPath(
      path,
      Paint()
        ..color = accent.withValues(alpha: 0.85)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4,
    );
    canvas.drawCircle(start, 5, Paint()..color = Colors.white);
    canvas.drawCircle(end, 6, Paint()..color = accent);
  }

  @override
  bool shouldRepaint(covariant _ProjectDevicePainter oldDelegate) {
    return oldDelegate.project.index != project.index ||
        oldDelegate.shift != shift;
  }
}
