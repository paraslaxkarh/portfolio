import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/animations/animated_typography.dart';
import 'package:portfolio/core/constants/portfolio_data.dart';
import 'package:portfolio/core/painters/particle_universe.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';
import 'package:portfolio/core/widgets/magnetic_interaction.dart';
import 'package:portfolio/features/awakening/painters/awakening_lattice_painter.dart';

/// Environment 00: Main Hero Experience after Digital Awakening.
class AwakeningHeroSection extends StatefulWidget {
  const AwakeningHeroSection({
    super.key,
    required this.startReveal,
    required this.onEnterProjects,
    required this.onEnterContact,
  });

  final bool startReveal;
  final VoidCallback onEnterProjects;
  final VoidCallback onEnterContact;

  @override
  State<AwakeningHeroSection> createState() => _AwakeningHeroSectionState();
}

class _AwakeningHeroSectionState extends State<AwakeningHeroSection> {
  Offset _pointer = Offset.zero;

  void _handleHover(PointerEvent event, Size size) {
    if (ResponsiveLayout.isMobile(context) || size.isEmpty) return;
    setState(() {
      _pointer = Offset(
        (((event.localPosition.dx / size.width) - 0.5) * 2).clamp(-1.0, 1.0),
        (((event.localPosition.dy / size.height) - 0.5) * 2).clamp(-1.0, 1.0),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewportHeight = MediaQuery.sizeOf(context).height;
    final minHeight = viewportHeight.clamp(680.0, 1080.0);
    final isMobile = ResponsiveLayout.isMobile(context);
    final isDesktop = ResponsiveLayout.isDesktop(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        return MouseRegion(
          onHover: (e) => _handleHover(e, Size(constraints.maxWidth, minHeight)),
          onExit: (_) => setState(() => _pointer = Offset.zero),
          child: Container(
            constraints: BoxConstraints(minHeight: minHeight),
            width: double.infinity,
            color: ArchitectureColors.obsidian,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Obsidian particle field + architectural grid
                Positioned.fill(
                  child: ParticleUniverse(pointerNormalized: _pointer),
                ),

                // Dimensional wireframe prism
                if (isDesktop)
                  Positioned(
                    right: ResponsiveLayout.gutter(context) * 0.5,
                    child: AwakeningLatticeVisual(
                      pointer: _pointer,
                      size: ResponsiveLayout.fluid(context, min: 320, max: 480),
                    ),
                  )
                else
                  Positioned(
                    top: minHeight * 0.14,
                    child: Opacity(
                      opacity: 0.45,
                      child: AwakeningLatticeVisual(
                        pointer: Offset.zero,
                        size: isMobile ? 250 : 320,
                      ),
                    ),
                  ),

                // Foreground editorial architecture
                ArchitecturalContainer(
                  verticalPadding: isMobile ? 110 : 120,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: isDesktop ? 740 : double.infinity,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _SystemStatusTag(trigger: widget.startReveal),
                          SizedBox(height: isMobile ? 22 : 28),
                          AnimatedTypography(
                            text: PortfolioData.fullName,
                            trigger: widget.startReveal,
                            delay: const Duration(milliseconds: 120),
                            style: Theme.of(context)
                                .textTheme
                                .displayLarge!
                                .copyWith(
                                  fontSize: ResponsiveLayout.fluid(
                                    context,
                                    min: 42,
                                    max: 88,
                                  ),
                                  letterSpacing: isMobile ? -1.4 : -3.0,
                                ),
                          ),
                          const SizedBox(height: 16),
                          AnimatedTypography(
                            text: PortfolioData.awakeningTagline,
                            wordByWord: true,
                            trigger: widget.startReveal,
                            delay: const Duration(milliseconds: 340),
                            slideDistance: 18,
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge!
                                .copyWith(
                                  fontSize: isMobile ? 12 : 14,
                                  letterSpacing: 3.0,
                                  color: ArchitectureColors.electricBlueSoft,
                                ),
                          ),
                          const SizedBox(height: 22),
                          Text(
                            '${PortfolioData.role.toUpperCase()}  ·  ${PortfolioData.experienceBadge}',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  fontSize: isMobile ? 10.5 : 11.5,
                                  color: ArchitectureColors.metallicSilver,
                                  letterSpacing: 1.8,
                                ),
                          )
                              .animate(target: widget.startReveal ? 1 : 0)
                              .fadeIn(delay: 520.ms, duration: 500.ms)
                              .slideY(begin: 0.2, end: 0),
                          const SizedBox(height: 16),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 580),
                            child: Text(
                              PortfolioData.heroStatement,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: isMobile ? 16 : 19,
                                    color: ArchitectureColors.warmWhite
                                        .withValues(alpha: 0.88),
                                  ),
                            ),
                          )
                              .animate(target: widget.startReveal ? 1 : 0)
                              .fadeIn(delay: 640.ms, duration: 550.ms)
                              .slideY(begin: 0.2, end: 0),
                          SizedBox(height: isMobile ? 32 : 42),
                          Wrap(
                            spacing: 14,
                            runSpacing: 14,
                            children: [
                              ArchitecturalActionButton(
                                label: 'ENTER EXHIBITION',
                                icon: Icons.arrow_downward_rounded,
                                onTap: widget.onEnterProjects,
                              ),
                              ArchitecturalActionButton(
                                label: 'NEXT CHAPTER',
                                isPrimary: false,
                                icon: Icons.north_east_rounded,
                                onTap: widget.onEnterContact,
                              ),
                            ],
                          )
                              .animate(target: widget.startReveal ? 1 : 0)
                              .fadeIn(delay: 760.ms, duration: 550.ms)
                              .slideY(begin: 0.2, end: 0),
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  bottom: 24,
                  left: ResponsiveLayout.gutter(context),
                  child: Text(
                    '00 // ${PortfolioData.systemSubtitle}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontSize: 10,
                          letterSpacing: 2.0,
                        ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SystemStatusTag extends StatelessWidget {
  const _SystemStatusTag({required this.trigger});

  final bool trigger;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(2),
        color: ArchitectureColors.iridescentSurface,
        border: Border.all(color: ArchitectureColors.hairlineBright),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            color: ArchitectureColors.electricBlue,
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              '${PortfolioData.systemName} // ONLINE',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: ArchitectureColors.warmWhite,
                    fontSize: 10.5,
                    letterSpacing: 2.0,
                  ),
            ),
          ),
        ],
      ),
    )
        .animate(target: trigger ? 1 : 0)
        .fadeIn(delay: 60.ms, duration: 450.ms);
  }
}
