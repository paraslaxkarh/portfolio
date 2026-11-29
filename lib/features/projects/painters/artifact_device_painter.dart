import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/constants/portfolio_data.dart';

/// Bespoke architectural device mockup & domain motif for each digital artifact.
class ArtifactDeviceVisual extends StatelessWidget {
  const ArtifactDeviceVisual({
    super.key,
    required this.artifact,
    this.isHovered = false,
  });

  final ProjectArtifactData artifact;
  final bool isHovered;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        decoration: BoxDecoration(
          color: ArchitectureColors.obsidian,
          border: Border.all(
            color: isHovered
                ? artifact.accentColor.withValues(alpha: 0.7)
                : ArchitectureColors.hairline,
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: AnimatedScale(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutCubic,
                  scale: isHovered ? 1.03 : 1.0,
                  child: CustomPaint(
                    painter: _ArtifactBlueprintPainter(artifact: artifact),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 14,
              left: 16,
              child: Text(
                artifact.code,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 10,
                      color: ArchitectureColors.mutedSteel,
                    ),
              ),
            ),
            Positioned(
              bottom: 14,
              right: 16,
              child: Text(
                'TAP TO INSPECT',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 9.5,
                      color: isHovered
                          ? ArchitectureColors.electricBlueSoft
                          : ArchitectureColors.mutedSteel,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArtifactBlueprintPainter extends CustomPainter {
  _ArtifactBlueprintPainter({required this.artifact});

  final ProjectArtifactData artifact;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final phoneW = math.min(size.width * 0.44, 178.0);
    final phoneH = math.min(size.height * 0.84, 320.0);

    // Architectural coordinate crosshairs
    final guidePaint = Paint()
      ..color = ArchitectureColors.gridLine.withValues(alpha: 0.08)
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(0, center.dy),
      Offset(size.width, center.dy),
      guidePaint,
    );
    canvas.drawLine(
      Offset(center.dx, 0),
      Offset(center.dx, size.height),
      guidePaint,
    );

    // Offset architectural blueprint plane behind device
    final planeRect = Rect.fromCenter(
      center: Offset(center.dx + phoneW * 0.34, center.dy + 14),
      width: phoneW * 0.9,
      height: phoneH * 0.62,
    );
    canvas.drawRect(
      planeRect,
      Paint()..color = ArchitectureColors.iridescentSurface,
    );
    canvas.drawRect(
      planeRect,
      Paint()
        ..color = artifact.accentColor.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    // Primary device silhouette
    final phoneRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(center.dx - phoneW * 0.14, center.dy),
        width: phoneW,
        height: phoneH,
      ),
      const Radius.circular(18),
    );
    canvas.drawRRect(
      phoneRect,
      Paint()..color = ArchitectureColors.obsidianElevated,
    );
    canvas.drawRRect(
      phoneRect,
      Paint()
        ..color = ArchitectureColors.hairlineBright
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    final inner = Rect.fromLTWH(
      phoneRect.left + 12,
      phoneRect.top + 20,
      phoneW - 24,
      phoneH - 40,
    );

    // Top status bar line
    canvas.drawRect(
      Rect.fromLTWH(inner.left, inner.top, inner.width * 0.45, 4),
      Paint()..color = artifact.accentColor.withValues(alpha: 0.8),
    );
    canvas.drawRect(
      Rect.fromLTWH(inner.left, inner.top + 12, inner.width, inner.height * 0.28),
      Paint()
        ..color = artifact.accentColor.withValues(alpha: 0.16)
        ..style = PaintingStyle.fill,
    );
    canvas.drawRect(
      Rect.fromLTWH(inner.left, inner.top + 12, inner.width, inner.height * 0.28),
      Paint()
        ..color = artifact.accentColor.withValues(alpha: 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    final accentStroke = Paint()
      ..color = artifact.accentColor.withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    switch (artifact.motif) {
      case ArtifactMotif.posMatrix:
        for (int r = 0; r < 3; r++) {
          for (int c = 0; c < 3; c++) {
            final cell = Rect.fromLTWH(
              inner.left + c * (inner.width / 3),
              inner.top + inner.height * 0.48 + r * 30,
              inner.width / 3 - 6,
              22,
            );
            canvas.drawRect(cell, accentStroke);
          }
        }
      case ArtifactMotif.curriculumGrid:
        for (int i = 0; i < 4; i++) {
          final y = inner.top + inner.height * (0.48 + i * 0.12);
          canvas.drawRect(
            Rect.fromLTWH(inner.left, y, inner.width * (0.9 - i * 0.14), 12),
            Paint()..color = artifact.accentColor.withValues(alpha: 0.42),
          );
        }
      case ArtifactMotif.commerceCatalog:
        final w = (inner.width - 8) / 2;
        for (int r = 0; r < 2; r++) {
          for (int c = 0; c < 2; c++) {
            canvas.drawRect(
              Rect.fromLTWH(
                inner.left + c * (w + 8),
                inner.top + inner.height * 0.48 + r * (w * 0.85 + 8),
                w,
                w * 0.78,
              ),
              accentStroke,
            );
          }
        }
      case ArtifactMotif.celestialKundli:
        final box = Rect.fromLTWH(
          inner.left + inner.width * 0.14,
          inner.top + inner.height * 0.48,
          inner.width * 0.72,
          inner.width * 0.72,
        );
        canvas.drawRect(box, accentStroke);
        canvas.drawLine(box.topLeft, box.bottomRight, accentStroke);
        canvas.drawLine(box.topRight, box.bottomLeft, accentStroke);
        final diamond = Path()
          ..moveTo(box.center.dx, box.top)
          ..lineTo(box.right, box.center.dy)
          ..lineTo(box.center.dx, box.bottom)
          ..lineTo(box.left, box.center.dy)
          ..close();
        canvas.drawPath(diamond, accentStroke);
      case ArtifactMotif.logisticsVector:
      case ArtifactMotif.dispatchRadar:
      case ArtifactMotif.courierMesh:
        final p1 = Offset(inner.left + 12, inner.top + inner.height * 0.84);
        final p2 = Offset(inner.center.dx, inner.top + inner.height * 0.65);
        final p3 = Offset(inner.right - 12, inner.top + inner.height * 0.50);
        final path = Path()
          ..moveTo(p1.dx, p1.dy)
          ..lineTo(p2.dx, p2.dy)
          ..lineTo(p3.dx, p3.dy);
        canvas.drawPath(path, accentStroke);
        canvas.drawCircle(p1, 4, Paint()..color = ArchitectureColors.warmWhite);
        canvas.drawCircle(p3, 5, Paint()..color = artifact.accentColor);
    }
  }

  @override
  bool shouldRepaint(covariant _ArtifactBlueprintPainter oldDelegate) {
    return oldDelegate.artifact.index != artifact.index;
  }
}
