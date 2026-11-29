import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/animations/scroll_reveal_block.dart';
import 'package:portfolio/core/constants/portfolio_data.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';
import 'package:portfolio/features/projects/widgets/project_artifact.dart';

/// Environment 03: PRODUCTS I BROUGHT TO LIFE.
/// Desktop: Pinned horizontal exhibition controlled by vertical scroll.
/// Mobile/Tablet: Vertical touch-friendly exhibition.
class CinematicProjectSectionSliver extends StatelessWidget {
  const CinematicProjectSectionSliver({super.key});

  @override
  Widget build(BuildContext context) {
    if (!ResponsiveLayout.isDesktop(context)) {
      return const SliverToBoxAdapter(child: _MobileProductsExhibition());
    }

    final projects = PortfolioData.projects;
    final viewportHeight = MediaQuery.sizeOf(context).height;
    final viewportWidth = MediaQuery.sizeOf(context).width;
    final cardWidth = (viewportWidth * 0.72).clamp(760.0, 1080.0);
    const cardGap = 40.0;
    final totalTrackWidth =
        projects.length * cardWidth + (projects.length - 1) * cardGap;
    final gutter = ResponsiveLayout.gutter(context);
    final maxTranslate =
        (totalTrackWidth - viewportWidth + gutter * 2).clamp(0.0, 15000.0);
    final scrollableSpan = (maxTranslate * 0.85).clamp(400.0, 12000.0);

    return SliverMainAxisGroup(
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: _ExhibitionPinnedDelegate(
            viewportHeight: viewportHeight,
            scrollableSpan: scrollableSpan,
            cardWidth: cardWidth,
            cardGap: cardGap,
            gutter: gutter,
            maxTranslate: maxTranslate,
          ),
        ),
      ],
    );
  }
}

class _ExhibitionPinnedDelegate extends SliverPersistentHeaderDelegate {
  _ExhibitionPinnedDelegate({
    required this.viewportHeight,
    required this.scrollableSpan,
    required this.cardWidth,
    required this.cardGap,
    required this.gutter,
    required this.maxTranslate,
  });

  final double viewportHeight;
  final double scrollableSpan;
  final double cardWidth;
  final double cardGap;
  final double gutter;
  final double maxTranslate;

  @override
  double get minExtent => viewportHeight;

  @override
  double get maxExtent => viewportHeight + scrollableSpan;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final projects = PortfolioData.projects;
    final progress = (shrinkOffset / scrollableSpan).clamp(0.0, 1.0);
    final currentX = -progress * maxTranslate;
    final activeIdx =
        (progress * (projects.length - 1)).round().clamp(0, projects.length - 1);

    return SizedBox(
      height: viewportHeight,
      width: double.infinity,
      child: Container(
        color: ArchitectureColors.obsidianElevated,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 56),
            ArchitecturalContainer(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '03 // PRODUCTS I BROUGHT TO LIFE',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: ArchitectureColors.electricBlueSoft,
                                    letterSpacing: 2.2,
                                  ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Digital Product Exhibition.',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(
                                fontSize: ResponsiveLayout.fluid(
                                  context,
                                  min: 32,
                                  max: 50,
                                ),
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Row(
                    children: [
                      Text(
                        '0${activeIdx + 1} / 0${projects.length}',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: ArchitectureColors.metallicSilver,
                            ),
                      ),
                      const SizedBox(width: 16),
                      Container(
                        width: 130,
                        height: 2,
                        color: ArchitectureColors.hairline,
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: progress.clamp(0.05, 1.0),
                          child: Container(
                            color: ArchitectureColors.electricBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: ClipRect(
                child: OverflowBox(
                  alignment: Alignment.centerLeft,
                  maxWidth: double.infinity,
                  child: Transform.translate(
                    offset: Offset(gutter + currentX, 0),
                    child: Row(
                      children: List.generate(projects.length, (i) {
                        final dist = (progress * (projects.length - 1) - i)
                            .abs()
                            .clamp(0.0, 1.0);
                        return Padding(
                          padding: EdgeInsets.only(
                            right: i < projects.length - 1 ? cardGap : 0,
                          ),
                          child: Transform.scale(
                            scale: 1.0 - dist * 0.045,
                            child: Opacity(
                              opacity: 1.0 - dist * 0.32,
                              child: SizedBox(
                                width: cardWidth,
                                child: ProjectArtifact(
                                  artifact: projects[i],
                                  artifactIndex: i,
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _ExhibitionPinnedDelegate oldDelegate) {
    return oldDelegate.viewportHeight != viewportHeight ||
        oldDelegate.scrollableSpan != scrollableSpan ||
        oldDelegate.cardWidth != cardWidth ||
        oldDelegate.maxTranslate != maxTranslate;
  }
}

class _MobileProductsExhibition extends StatelessWidget {
  const _MobileProductsExhibition();

  @override
  Widget build(BuildContext context) {
    final projects = PortfolioData.projects;
    return Container(
      width: double.infinity,
      color: ArchitectureColors.obsidianElevated,
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: ArchitecturalContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ScrollRevealBlock(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '03 // PRODUCTS I BROUGHT TO LIFE',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: ArchitectureColors.electricBlueSoft,
                          letterSpacing: 2.0,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Digital Product Exhibition.',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontSize:
                              ResponsiveLayout.fluid(context, min: 30, max: 44),
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            ...List.generate(projects.length, (i) {
              return Padding(
                padding: EdgeInsets.only(bottom: i < projects.length - 1 ? 24 : 0),
                child: ScrollRevealBlock(
                  delay: const Duration(milliseconds: 50),
                  child: ProjectArtifact(
                    artifact: projects[i],
                    artifactIndex: i,
                    isCompact: true,
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
