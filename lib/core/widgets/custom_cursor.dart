import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/app_theme.dart';
import 'package:portfolio/core/responsive/responsive.dart';

/// Smooth desktop custom cursor overlay that follows mouse pointers.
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
    if (Responsive.isMobile(context) || Responsive.reduceMotion(context)) {
      return widget.child;
    }

    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerHover: (event) {
        if (event.kind == PointerDeviceKind.mouse) {
          setState(() {
            _position = event.position;
            _visible = true;
          });
        }
      },
      onPointerMove: (event) {
        if (event.kind == PointerDeviceKind.mouse) {
          setState(() {
            _position = event.position;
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
                      duration: const Duration(milliseconds: 95),
                      curve: Curves.easeOutCubic,
                      left: _position.dx - (_pressed ? 14 : 18),
                      top: _position.dy - (_pressed ? 14 : 18),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 140),
                        width: _pressed ? 28 : 36,
                        height: _pressed ? 28 : 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.electricBlueLight.withValues(alpha: 0.45),
                            width: 1.2,
                          ),
                          color: AppColors.electricBlue.withValues(
                            alpha: _pressed ? 0.12 : 0.04,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: _position.dx - 2.5,
                      top: _position.dy - 2.5,
                      child: Container(
                        width: 5,
                        height: 5,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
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
