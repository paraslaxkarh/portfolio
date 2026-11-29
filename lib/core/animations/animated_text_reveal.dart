import 'dart:async';
import 'package:flutter/material.dart';
import 'package:portfolio/core/responsive/responsive.dart';

/// Reveals [text] character-by-character or word-by-word with smooth slide and fade.
class AnimatedTextReveal extends StatefulWidget {
  const AnimatedTextReveal({
    super.key,
    required this.text,
    required this.style,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 950),
    this.wordByWord = false,
    this.textAlign = TextAlign.start,
    this.gradient,
    this.slideOffset = 28.0,
    this.trigger = true,
  });

  final String text;
  final TextStyle style;
  final Duration delay;
  final Duration duration;
  final bool wordByWord;
  final TextAlign textAlign;
  final Gradient? gradient;
  final double slideOffset;
  final bool trigger;

  @override
  State<AnimatedTextReveal> createState() => _AnimatedTextRevealState();
}

class _AnimatedTextRevealState extends State<AnimatedTextReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _delayTimer;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    if (widget.trigger) {
      _startWithDelay();
    }
  }

  @override
  void didUpdateWidget(covariant AnimatedTextReveal oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.trigger && !_started) {
      _startWithDelay();
    }
  }

  void _startWithDelay() {
    _started = true;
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
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (Responsive.reduceMotion(context)) {
      return _wrapGradient(
        Text(widget.text, style: widget.style, textAlign: widget.textAlign),
      );
    }

    final tokens = widget.wordByWord
        ? widget.text.split(' ')
        : widget.text.split('');

    final count = tokens.length;

    return _wrapGradient(
      Wrap(
        alignment: _wrapAlignment(widget.textAlign),
        runSpacing: 4,
        children: List.generate(count, (index) {
          final start = (index / (count + 4)).clamp(0.0, 0.72);
          final end = (start + 0.35).clamp(0.0, 1.0);
          final curve = CurvedAnimation(
            parent: _controller,
            curve: Interval(start, end, curve: Curves.easeOutCubic),
          );

          final token = widget.wordByWord && index < count - 1
              ? '${tokens[index]} '
              : tokens[index];

          return AnimatedBuilder(
            animation: curve,
            builder: (context, child) {
              final value = curve.value;
              return Opacity(
                opacity: value,
                child: Transform.translate(
                  offset: Offset(0, (1 - value) * widget.slideOffset),
                  child: child,
                ),
              );
            },
            child: Text(token, style: widget.style),
          );
        }),
      ),
    );
  }

  Widget _wrapGradient(Widget child) {
    if (widget.gradient == null) return child;
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => widget.gradient!.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: child,
    );
  }

  WrapAlignment _wrapAlignment(TextAlign align) {
    return switch (align) {
      TextAlign.center => WrapAlignment.center,
      TextAlign.right || TextAlign.end => WrapAlignment.end,
      _ => WrapAlignment.start,
    };
  }
}
