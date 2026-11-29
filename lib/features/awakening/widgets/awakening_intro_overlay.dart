import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/constants/portfolio_data.dart';
import 'package:portfolio/core/painters/particle_universe.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';

/// Opening sequence: THE DIGITAL AWAKENING.
/// Particles emerge, an architectural grid forms, particles assemble into PARAS,
/// "ENGINEERING THE UNIMAGINED." appears, and visitors can skip at any time.
class AwakeningIntroOverlay extends StatefulWidget {
  const AwakeningIntroOverlay({super.key, required this.onComplete});

  final VoidCallback onComplete;

  @override
  State<AwakeningIntroOverlay> createState() => _AwakeningIntroOverlayState();
}

class _AwakeningIntroOverlayState extends State<AwakeningIntroOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Offset _pointer = Offset.zero;
  bool _completed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _finish();
      }
    });
    _controller.forward();
  }

  void _finish() {
    if (_completed) return;
    _completed = true;
    widget.onComplete();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return MouseRegion(
      onHover: (e) {
        if (isMobile) return;
        final size = MediaQuery.sizeOf(context);
        setState(() {
          _pointer = Offset(
            ((e.position.dx / size.width) - 0.5) * 2,
            ((e.position.dy / size.height) - 0.5) * 2,
          );
        });
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final t = _controller.value;
          final particleAppear = (t / 0.35).clamp(0.0, 1.0);
          final gridAppear = ((t - 0.15) / 0.35).clamp(0.0, 1.0);
          final wordAppear = ((t - 0.32) / 0.30).clamp(0.0, 1.0);
          final taglineAppear = ((t - 0.52) / 0.24).clamp(0.0, 1.0);
          final curtainOut = ((t - 0.82) / 0.18).clamp(0.0, 1.0);

          return IgnorePointer(
            ignoring: curtainOut > 0.7,
            child: Opacity(
              opacity: 1.0 - curtainOut,
              child: Container(
                color: ArchitectureColors.obsidian,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned.fill(
                      child: ParticleUniverse(
                        pointerNormalized: _pointer,
                        particleDensity: particleAppear,
                        gridOpacity: gridAppear,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Opacity(
                            opacity: wordAppear,
                            child: Transform.scale(
                              scale: 0.92 + wordAppear * 0.08,
                              child: Text(
                                'PARAS',
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .displayLarge
                                    ?.copyWith(
                                      fontSize: ResponsiveLayout.fluid(
                                        context,
                                        min: 48,
                                        max: 112,
                                      ),
                                      letterSpacing:
                                          (1 - wordAppear) * 18 + 4,
                                      color: ArchitectureColors.warmWhite,
                                    ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Opacity(
                            opacity: taglineAppear,
                            child: Transform.translate(
                              offset: Offset(0, (1 - taglineAppear) * 14),
                              child: Text(
                                PortfolioData.awakeningTagline,
                                textAlign: TextAlign.center,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                      fontSize: isMobile ? 11 : 13,
                                      letterSpacing: 3.2,
                                      color:
                                          ArchitectureColors.electricBlueSoft,
                                    ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: 32,
                      right: ResponsiveLayout.gutter(context),
                      child: Semantics(
                        button: true,
                        label: 'Skip opening sequence',
                        child: TextButton(
                          onPressed: _finish,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'SKIP INTRO',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: ArchitectureColors.metallicSilver,
                                      letterSpacing: 2.0,
                                    ),
                              ),
                              const SizedBox(width: 6),
                              const Icon(
                                Icons.arrow_forward_rounded,
                                size: 14,
                                color: ArchitectureColors.electricBlueSoft,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
