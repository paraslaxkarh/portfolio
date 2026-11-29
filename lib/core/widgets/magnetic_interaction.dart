import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';

/// Magnetic architectural interaction wrapper & button.
class MagneticInteraction extends StatefulWidget {
  const MagneticInteraction({
    super.key,
    required this.child,
    this.onTap,
    this.strength = 0.25,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onTap;
  final double strength;
  final String? semanticLabel;

  @override
  State<MagneticInteraction> createState() => _MagneticInteractionState();
}

class _MagneticInteractionState extends State<MagneticInteraction> {
  Offset _offset = Offset.zero;
  bool _hovered = false;

  void _onHover(PointerEvent e) {
    if (ResponsiveLayout.isMobile(context) ||
        ResponsiveLayout.reduceMotion(context)) {
      return;
    }
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final center = Offset(box.size.width / 2, box.size.height / 2);
    final delta = e.localPosition - center;
    setState(() {
      _offset = Offset(
        (delta.dx * widget.strength).clamp(-12.0, 12.0),
        (delta.dy * widget.strength).clamp(-8.0, 8.0),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onHover: _onHover,
      onExit: (_) => setState(() {
        _hovered = false;
        _offset = Offset.zero;
      }),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(_offset.dx, _offset.dy, 0)
          ..scale(_hovered && widget.onTap != null ? 1.02 : 1.0),
        transformAlignment: Alignment.center,
        child: Semantics(
          button: widget.onTap != null,
          label: widget.semanticLabel,
          child: GestureDetector(
            onTap: widget.onTap,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

/// Architectural hairline CTA button with restrained electric blue accent.
class ArchitecturalActionButton extends StatefulWidget {
  const ArchitecturalActionButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.isPrimary = true,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final bool isPrimary;

  @override
  State<ArchitecturalActionButton> createState() =>
      _ArchitecturalActionButtonState();
}

class _ArchitecturalActionButtonState extends State<ArchitecturalActionButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MagneticInteraction(
      onTap: widget.onTap,
      semanticLabel: widget.label,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: widget.isPrimary
                ? (_hovered
                    ? ArchitectureColors.electricBlue
                    : ArchitectureColors.electricBlue.withValues(alpha: 0.9))
                : (_hovered
                    ? ArchitectureColors.iridescentHighlight
                    : ArchitectureColors.iridescentSurface),
            border: Border.all(
              color: widget.isPrimary
                  ? ArchitectureColors.electricBlueSoft.withValues(
                      alpha: _hovered ? 0.9 : 0.45,
                    )
                  : (_hovered
                      ? ArchitectureColors.electricBlueSoft
                      : ArchitectureColors.hairlineBright),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        fontSize: 12,
                        letterSpacing: 1.5,
                        color: ArchitectureColors.warmWhite,
                      ),
                ),
              ),
              if (widget.icon != null) ...[
                const SizedBox(width: 10),
                Icon(
                  widget.icon,
                  size: 16,
                  color: ArchitectureColors.warmWhite,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
