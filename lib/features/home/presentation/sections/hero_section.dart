import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portfolio/app/constants/app_constants.dart';
import 'package:portfolio/app/theme/app_theme.dart';
import 'package:portfolio/core/animations/animated_gradient_background.dart';
import 'package:portfolio/core/animations/animated_text_reveal.dart';
import 'package:portfolio/core/animations/floating_elements.dart';
import 'package:portfolio/core/responsive/responsive.dart';
import 'package:portfolio/core/widgets/magnetic_button.dart';

/// Full-screen cinematic hero section with mouse-responsive 3D orbital visual
/// and character-by-character typography reveal.
class HeroSection extends StatefulWidget {
  const HeroSection({
    super.key,
    required this.onExploreProjects,
    required this.onContactTap,
    required this.startReveal,
  });

  final VoidCallback onExploreProjects;
  final VoidCallback onContactTap;
  final bool startReveal;

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  Offset _pointerNormalized = Offset.zero;

  void _updatePointer(PointerEvent event, Size size) {
    if (Responsive.isMobile(context) || size.isEmpty) return;
    final nx = ((event.localPosition.dx / size.width) - 0.5) * 2;
    final ny = ((event.localPosition.dy / size.height) - 0.5) * 2;
    setState(() {
      _pointerNormalized = Offset(nx.clamp(-1.0, 1.0), ny.clamp(-1.0, 1.0));
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewportHeight = MediaQuery.sizeOf(context).height;
    final isMobile = Responsive.isMobile(context);
    final isDesktop = Responsive.isDesktop(context);
    final minHeight = viewportHeight.clamp(680.0, 1080.0);

    return LayoutBuilder(
      builder: (context, constraints) {
        return MouseRegion(
          onHover: (e) => _updatePointer(
            e,
            Size(constraints.maxWidth, minHeight),
          ),
          onExit: (_) => setState(() => _pointerNormalized = Offset.zero),
          child: Container(
            constraints: BoxConstraints(minHeight: minHeight),
            width: double.infinity,
            color: AppColors.background,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Ambient animated gradient orbs
                Positioned.fill(
                  child: AnimatedGradientBackground(
                    pointerOffset: _pointerNormalized,
                    intensity: 1.0,
                  ),
                ),

                // Subtle architectural grid lines
                Positioned.fill(
                  child: IgnorePointer(
                    child: CustomPaint(
                      painter: _SubtleGridPainter(),
                    ),
                  ),
                ),

                // Floating 3D-inspired orbital visual
                if (isDesktop)
                  Positioned(
                    right: Responsive.horizontalPadding(context) * 0.6,
                    child: Opacity(
                      opacity: 0.9,
                      child: FloatingElements(
                        pointerOffset: _pointerNormalized,
                        size: Responsive.fluid(context, min: 300, max: 480),
                      ),
                    ),
                  )
                else
                  Positioned(
                    top: minHeight * 0.14,
                    child: Opacity(
                      opacity: 0.42,
                      child: FloatingElements(
                        pointerOffset: Offset.zero,
                        size: isMobile ? 260 : 340,
                      ),
                    ),
                  ),

                // Main foreground typography & CTAs
                SectionContainer(
                  verticalPadding: isMobile ? 110 : 120,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: isDesktop ? 760 : double.infinity,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _EyebrowBadge(
                            role: AppConstants.role,
                            trigger: widget.startReveal,
                          ),
                          SizedBox(height: isMobile ? 22 : 28),
                          AnimatedTextReveal(
                            text: AppConstants.name,
                            trigger: widget.startReveal,
                            delay: const Duration(milliseconds: 140),
                            duration: const Duration(milliseconds: 1000),
                            gradient: AppColors.subtleTextGradient,
                            style: Theme.of(context)
                                .textTheme
                                .displayLarge!
                                .copyWith(
                                  fontSize: Responsive.fluid(
                                    context,
                                    min: 44,
                                    max: 96,
                                  ),
                                  height: 0.94,
                                  letterSpacing: isMobile ? -1.5 : -3.2,
                                ),
                          ),
                          SizedBox(height: isMobile ? 20 : 26),
                          AnimatedTextReveal(
                            text: AppConstants.heroTagline,
                            wordByWord: true,
                            trigger: widget.startReveal,
                            delay: const Duration(milliseconds: 380),
                            duration: const Duration(milliseconds: 900),
                            slideOffset: 20,
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(
                                  fontSize: Responsive.fluid(
                                    context,
                                    min: 22,
                                    max: 40,
                                  ),
                                  color: AppColors.textPrimary.withValues(alpha: 0.92),
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: -0.8,
                                ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            AppConstants.heroSubtitle,
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(
                                  fontSize: isMobile ? 11 : 12.5,
                                  color: AppColors.textSecondary,
                                  letterSpacing: isMobile ? 0.8 : 1.5,
                                ),
                          )
                              .animate(target: widget.startReveal ? 1 : 0)
                              .fadeIn(
                                delay: 620.ms,
                                duration: 600.ms,
                                curve: Curves.easeOutCubic,
                              )
                              .slideY(begin: 0.25, end: 0),
                          SizedBox(height: isMobile ? 34 : 44),
                          Wrap(
                            spacing: 16,
                            runSpacing: 14,
                            children: [
                              MagneticButton(
                                label: 'Explore Selected Work',
                                icon: Icons.arrow_downward_rounded,
                                onTap: widget.onExploreProjects,
                              ),
                              MagneticButton(
                                label: 'Start a Conversation',
                                isPrimary: false,
                                icon: Icons.north_east_rounded,
                                onTap: widget.onContactTap,
                              ),
                            ],
                          )
                              .animate(target: widget.startReveal ? 1 : 0)
                              .fadeIn(
                                delay: 780.ms,
                                duration: 600.ms,
                                curve: Curves.easeOutCubic,
                              )
                              .slideY(begin: 0.2, end: 0),
                        ],
                      ),
                    ),
                  ),
                ),

                // Animated scroll indicator
                Positioned(
                  bottom: 28,
                  child: _ScrollIndicator(onTap: widget.onExploreProjects),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _EyebrowBadge extends StatelessWidget {
  const _EyebrowBadge({required this.role, required this.trigger});

  final String role;
  final bool trigger;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: Colors.white.withValues(alpha: 0.04),
        border: Border.all(color: AppColors.borderMedium),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.electricBlueLight,
            ),
          )
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .scale(
                begin: const Offset(0.85, 0.85),
                end: const Offset(1.25, 1.25),
                duration: 1200.ms,
              )
              .fade(begin: 0.55, end: 1.0),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              role.toUpperCase(),
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 11,
                    letterSpacing: Responsive.isMobile(context) ? 1.4 : 2.0,
                  ),
            ),
          ),
        ],
      ),
    )
        .animate(target: trigger ? 1 : 0)
        .fadeIn(delay: 80.ms, duration: 500.ms)
        .slideY(begin: 0.2, end: 0);
  }
}

class _ScrollIndicator extends StatelessWidget {
  const _ScrollIndicator({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'SCROLL',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontSize: 10,
                    letterSpacing: 2.8,
                    color: AppColors.textMuted,
                  ),
            ),
            const SizedBox(height: 10),
            Container(
              width: 1.5,
              height: 36,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.electricBlueLight.withValues(alpha: 0.9),
                    Colors.transparent,
                  ],
                ),
              ),
            )
                .animate(onPlay: (c) => c.repeat())
                .slideY(begin: -0.25, end: 0.35, duration: 1500.ms)
                .fadeIn(duration: 500.ms)
                .then()
                .fadeOut(duration: 600.ms),
          ],
        ),
      ),
    );
  }
}

class _SubtleGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.025)
      ..strokeWidth = 1;

    const spacing = 96.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
