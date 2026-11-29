import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/app_theme.dart';
import 'package:portfolio/core/responsive/responsive.dart';

/// A desktop magnetic CTA button that subtly pulls toward the pointer on hover.
class MagneticButton extends StatefulWidget {
  const MagneticButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.isPrimary = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
    this.strength = 0.28,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final bool isPrimary;
  final EdgeInsetsGeometry padding;
  final double strength;

  @override
  State<MagneticButton> createState() => _MagneticButtonState();
}

class _MagneticButtonState extends State<MagneticButton> {
  Offset _offset = Offset.zero;
  bool _hovered = false;

  void _onHover(PointerEvent event, Size size) {
    if (Responsive.isMobile(context) || Responsive.reduceMotion(context)) {
      return;
    }
    final center = Offset(size.width / 2, size.height / 2);
    final delta = event.localPosition - center;
    setState(() {
      _offset = Offset(
        (delta.dx * widget.strength).clamp(-14.0, 14.0),
        (delta.dy * widget.strength).clamp(-10.0, 10.0),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hovered = true),
          onHover: (e) {
            final renderBox = context.findRenderObject() as RenderBox?;
            if (renderBox != null) {
              _onHover(e, renderBox.size);
            }
          },
          onExit: (_) => setState(() {
            _hovered = false;
            _offset = Offset.zero;
          }),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            transform: Matrix4.translationValues(_offset.dx, _offset.dy, 0)
              ..scale(_hovered ? 1.03 : 1.0),
            transformAlignment: Alignment.center,
            child: Semantics(
              button: true,
              label: widget.label,
              child: InkWell(
                onTap: widget.onTap,
                borderRadius: BorderRadius.circular(100),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  padding: widget.padding,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    gradient: widget.isPrimary
                        ? AppColors.accentGradient
                        : null,
                    color: widget.isPrimary
                        ? null
                        : (_hovered
                            ? Colors.white.withValues(alpha: 0.08)
                            : Colors.white.withValues(alpha: 0.03)),
                    border: Border.all(
                      color: widget.isPrimary
                          ? (_hovered
                              ? Colors.white.withValues(alpha: 0.45)
                              : Colors.white.withValues(alpha: 0.15))
                          : (_hovered
                              ? AppColors.electricBlueLight.withValues(alpha: 0.65)
                              : AppColors.borderMedium),
                      width: 1,
                    ),
                    boxShadow: _hovered && widget.isPrimary
                        ? [
                            BoxShadow(
                              color: AppColors.electricBlue.withValues(alpha: 0.35),
                              blurRadius: 28,
                              spreadRadius: -4,
                            ),
                          ]
                        : null,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          widget.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.2,
                              ),
                        ),
                      ),
                      if (widget.icon != null) ...[
                        const SizedBox(width: 10),
                        AnimatedSlide(
                          duration: const Duration(milliseconds: 200),
                          offset: _hovered ? const Offset(0.15, 0) : Offset.zero,
                          child: Icon(
                            widget.icon,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
