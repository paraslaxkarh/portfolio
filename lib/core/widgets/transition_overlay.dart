import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';

/// Architectural shutter/scanline transition overlay when jumping sections.
class TransitionOverlay extends StatelessWidget {
  const TransitionOverlay({super.key, required this.visible});

  final bool visible;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 220),
        opacity: visible ? 0.36 : 0.0,
        child: Container(
          color: ArchitectureColors.obsidian,
          alignment: Alignment.center,
          child: Container(
            height: 1,
            width: double.infinity,
            color: ArchitectureColors.electricBlue.withValues(alpha: 0.55),
          ),
        ),
      ),
    );
  }
}
