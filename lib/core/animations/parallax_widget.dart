import 'package:flutter/material.dart';
import 'package:portfolio/core/responsive/responsive.dart';

/// Applies a smooth vertical parallax translation driven by [scrollController].
class ParallaxWidget extends StatelessWidget {
  const ParallaxWidget({
    super.key,
    required this.scrollController,
    required this.child,
    this.speed = 0.15,
    this.maxOffset = 80,
  });

  final ScrollController scrollController;
  final Widget child;
  final double speed;
  final double maxOffset;

  @override
  Widget build(BuildContext context) {
    if (Responsive.reduceMotion(context)) return child;

    return AnimatedBuilder(
      animation: scrollController,
      builder: (context, innerChild) {
        final offset = scrollController.hasClients ? scrollController.offset : 0.0;
        final shift = (offset * speed).clamp(-maxOffset, maxOffset);
        return Transform.translate(
          offset: Offset(0, -shift),
          child: innerChild,
        );
      },
      child: child,
    );
  }
}
