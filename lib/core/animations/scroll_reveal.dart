import 'dart:async';
import 'package:flutter/material.dart';
import 'package:portfolio/core/responsive/responsive.dart';
import 'package:visibility_detector/visibility_detector.dart';

/// Reveals its [child] smoothly when it enters the viewport.
class ScrollReveal extends StatefulWidget {
  const ScrollReveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 700),
    this.offset = const Offset(0, 32),
    this.initialScale = 0.98,
    this.visibilityThreshold = 0.12,
    this.revealKey,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset offset;
  final double initialScale;
  final double visibilityThreshold;
  final Key? revealKey;

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _curved;
  Timer? _delayTimer;
  bool _hasRevealed = false;
  late final Key _detectorKey;

  @override
  void initState() {
    super.initState();
    _detectorKey = widget.revealKey ?? UniqueKey();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _curved = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _triggerReveal() {
    if (_hasRevealed) return;
    _hasRevealed = true;
    if (widget.delay > Duration.zero) {
      _delayTimer?.cancel();
      _delayTimer = Timer(widget.delay, () {
        if (mounted) _controller.forward();
      });
    } else if (mounted) {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (Responsive.reduceMotion(context)) {
      return widget.child;
    }

    return VisibilityDetector(
      key: _detectorKey,
      onVisibilityChanged: (info) {
        if (!_hasRevealed && info.visibleFraction >= widget.visibilityThreshold) {
          _triggerReveal();
        }
      },
      child: AnimatedBuilder(
        animation: _curved,
        builder: (context, child) {
          final t = _curved.value;
          final dx = widget.offset.dx * (1 - t);
          final dy = widget.offset.dy * (1 - t);
          final scale = widget.initialScale + (1 - widget.initialScale) * t;

          return Opacity(
            opacity: t,
            child: Transform.translate(
              offset: Offset(dx, dy),
              child: Transform.scale(scale: scale, child: child),
            ),
          );
        },
        child: widget.child,
      ),
    );
  }
}
