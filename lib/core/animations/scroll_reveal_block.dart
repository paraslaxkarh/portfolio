import 'dart:async';
import 'package:flutter/material.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';
import 'package:visibility_detector/visibility_detector.dart';

/// Viewport-triggered architectural reveal block.
class ScrollRevealBlock extends StatefulWidget {
  const ScrollRevealBlock({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 680),
    this.offset = const Offset(0, 26),
    this.threshold = 0.1,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset offset;
  final double threshold;

  @override
  State<ScrollRevealBlock> createState() => _ScrollRevealBlockState();
}

class _ScrollRevealBlockState extends State<ScrollRevealBlock>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _curve;
  late final Key _visKey;
  Timer? _timer;
  bool _revealed = false;

  @override
  void initState() {
    super.initState();
    _visKey = UniqueKey();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _curve = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _trigger() {
    if (_revealed) return;
    _revealed = true;
    if (widget.delay > Duration.zero) {
      _timer?.cancel();
      _timer = Timer(widget.delay, () {
        if (mounted) _controller.forward();
      });
    } else if (mounted) {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (ResponsiveLayout.reduceMotion(context)) return widget.child;

    return VisibilityDetector(
      key: _visKey,
      onVisibilityChanged: (info) {
        if (!_revealed && info.visibleFraction >= widget.threshold) {
          _trigger();
        }
      },
      child: AnimatedBuilder(
        animation: _curve,
        builder: (context, child) {
          final t = _curve.value;
          return Opacity(
            opacity: t,
            child: Transform.translate(
              offset: Offset(
                widget.offset.dx * (1 - t),
                widget.offset.dy * (1 - t),
              ),
              child: child,
            ),
          );
        },
        child: widget.child,
      ),
    );
  }
}
