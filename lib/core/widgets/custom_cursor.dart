import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';

/// Precision architectural reticle cursor on desktop mouse devices.
class CustomCursor extends StatefulWidget {
  const CustomCursor({super.key, required this.child});

  final Widget child;

  @override
  State<CustomCursor> createState() => _CustomCursorState();
}

class _CustomCursorState extends State<CustomCursor> {
  Offset _position = const Offset(-100, -100);
  bool _visible = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    if (ResponsiveLayout.isMobile(context) ||
        ResponsiveLayout.reduceMotion(context)) {
      return widget.child;
    }

    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerHover: (e) {
        if (e.kind == PointerDeviceKind.mouse) {
          setState(() {
            _position = e.position;
            _visible = true;
          });
        }
      },
      onPointerMove: (e) {
        if (e.kind == PointerDeviceKind.mouse) {
          setState(() {
            _position = e.position;
            _visible = true;
          });
        }
      },
      onPointerDown: (_) => setState(() => _pressed = true),
      onPointerUp: (_) => setState(() => _pressed = false),
      child: Stack(
        children: [
          widget.child,
          if (_visible)
            Positioned.fill(
              child: IgnorePointer(
                child: Stack(
                  children: [
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 85),
                      curve: Curves.easeOutCubic,
                      left: _position.dx - (_pressed ? 12 : 16),
                      top: _position.dy - (_pressed ? 12 : 16),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 120),
                        width: _pressed ? 24 : 32,
                        height: _pressed ? 24 : 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: ArchitectureColors.electricBlueSoft
                                .withValues(alpha: 0.55),
                            width: 1,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: _position.dx - 2,
                      top: _position.dy - 2,
                      child: Container(
                        width: 4,
                        height: 4,
                        color: ArchitectureColors.warmWhite,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
