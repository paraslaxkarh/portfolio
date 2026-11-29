import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/app_theme.dart';

/// Cinematic initial page loader with monogram reveal and curtain transition.
class PageLoader extends StatefulWidget {
  const PageLoader({super.key, required this.onFinished});

  final VoidCallback onFinished;

  @override
  State<PageLoader> createState() => _PageLoaderState();
}

class _PageLoaderState extends State<PageLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _progress;
  late final Animation<double> _fadeOut;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1250),
    );

    _progress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.75, curve: Curves.easeInOutCubic),
    );
    _fadeOut = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.76, 1.0, curve: Curves.easeOutCubic),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onFinished();
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final opacity = 1.0 - _fadeOut.value;
        final slideUp = -40.0 * _fadeOut.value;
        return IgnorePointer(
          ignoring: _fadeOut.value > 0.5,
          child: Opacity(
            opacity: opacity,
            child: Container(
              color: AppColors.background,
              alignment: Alignment.center,
              child: Transform.translate(
                offset: Offset(0, slideUp),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ShaderMask(
                      blendMode: BlendMode.srcIn,
                      shaderCallback: (bounds) =>
                          AppColors.accentGradient.createShader(bounds),
                      child: Text(
                        'PL',
                        style: Theme.of(context).textTheme.displayMedium?.copyWith(
                              fontSize: 48,
                              letterSpacing: -2,
                            ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      width: 180,
                      height: 2,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: _progress.value.clamp(0.02, 1.0),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: AppColors.accentGradient,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'CRAFTING DIGITAL EXPERIENCES',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontSize: 10,
                            letterSpacing: 2.6,
                            color: AppColors.textMuted,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
