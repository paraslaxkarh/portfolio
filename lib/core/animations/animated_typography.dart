import 'dart:async';
import 'package:flutter/material.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';

/// Experimental architectural typography reveal (character or word kinetic clip).
class AnimatedTypography extends StatefulWidget {
  const AnimatedTypography({
    super.key,
    required this.text,
    required this.style,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 900),
    this.wordByWord = false,
    this.trigger = true,
    this.textAlign = TextAlign.start,
    this.slideDistance = 26.0,
  });

  final String text;
  final TextStyle style;
  final Duration delay;
  final Duration duration;
  final bool wordByWord;
  final bool trigger;
  final TextAlign textAlign;
  final double slideDistance;

  @override
  State<AnimatedTypography> createState() => _AnimatedTypographyState();
}

class _AnimatedTypographyState extends State<AnimatedTypography>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _timer;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    if (widget.trigger) _kickoff();
  }

  @override
  void didUpdateWidget(covariant AnimatedTypography oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.trigger && !_started) _kickoff();
  }

  void _kickoff() {
    _started = true;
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
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (ResponsiveLayout.reduceMotion(context)) {
      return Text(widget.text, style: widget.style, textAlign: widget.textAlign);
    }

    final tokens =
        widget.wordByWord ? widget.text.split(' ') : widget.text.split('');
    final total = tokens.length;

    return Wrap(
      alignment: switch (widget.textAlign) {
        TextAlign.center => WrapAlignment.center,
        TextAlign.right || TextAlign.end => WrapAlignment.end,
        _ => WrapAlignment.start,
      },
      runSpacing: 4,
      children: List.generate(total, (i) {
        final start = (i / (total + 5)).clamp(0.0, 0.72);
        final end = (start + 0.34).clamp(0.0, 1.0);
        final anim = CurvedAnimation(
          parent: _controller,
          curve: Interval(start, end, curve: Curves.easeOutCubic),
        );
        final token =
            widget.wordByWord && i < total - 1 ? '${tokens[i]} ' : tokens[i];

        return AnimatedBuilder(
          animation: anim,
          builder: (context, child) {
            final t = anim.value;
            return ClipRect(
              child: Opacity(
                opacity: t,
                child: Transform.translate(
                  offset: Offset(0, (1 - t) * widget.slideDistance),
                  child: child,
                ),
              ),
            );
          },
          child: Text(token, style: widget.style),
        );
      }),
    );
  }
}
