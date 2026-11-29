import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/app_theme.dart';
import 'package:portfolio/core/animations/scroll_reveal.dart';
import 'package:portfolio/core/responsive/responsive.dart';
import 'package:portfolio/features/projects/data/projects_data.dart';
import 'package:portfolio/features/projects/widgets/project_showcase.dart';

/// Selected Projects section:
/// - Desktop: Native SliverMainAxisGroup + SliverPersistentHeader(pinned: true)
///   using shrinkOffset for a zero-jitter horizontal project gallery.
/// - Mobile/Tablet: Naturally scrolling vertical project gallery.
class ProjectsSectionSliver extends StatelessWidget {
  const ProjectsSectionSliver({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    if (!isDesktop) {
      return SliverToBoxAdapter(child: _MobileProjectsLayout());
    }

    final projects = ProjectsData.projects;
    final viewportHeight = MediaQuery.sizeOf(context).height;
    final viewportWidth = MediaQuery.sizeOf(context).width;
    final cardWidth = (viewportWidth * 0.72).clamp(760.0, 1080.0);
    const cardGap = 40.0;
    final totalTrackWidth =
        projects.length * cardWidth + (projects.length - 1) * cardGap;
    final horizontalPad = Responsive.horizontalPadding(context);
    final maxHorizontalTranslate =
        (totalTrackWidth - viewportWidth + horizontalPad * 2)
            .clamp(0.0, 15000.0);

    final scrollableSpan = (maxHorizontalTranslate * 0.85).clamp(400.0, 12000.0);

    return SliverMainAxisGroup(
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: _ProjectsPinnedDelegate(
            viewportHeight: viewportHeight,
            scrollableSpan: scrollableSpan,
            cardWidth: cardWidth,
            cardGap: cardGap,
            horizontalPad: horizontalPad,
            maxHorizontalTranslate: maxHorizontalTranslate,
          ),
        ),
      ],
    );
  }
}

class _ProjectsPinnedDelegate extends SliverPersistentHeaderDelegate {
  _ProjectsPinnedDelegate({
    required this.viewportHeight,
    required this.scrollableSpan,
    required this.cardWidth,
    required this.cardGap,
    required this.horizontalPad,
    required this.maxHorizontalTranslate,
  });

  final double viewportHeight;
  final double scrollableSpan;
  final double cardWidth;
  final double cardGap;
  final double horizontalPad;
  final double maxHorizontalTranslate;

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
    final projects = ProjectsData.projects;
    final progress = (shrinkOffset / scrollableSpan).clamp(0.0, 1.0);
    final currentX = -progress * maxHorizontalTranslate;
    final activeIdx =
        (progress * (projects.length - 1)).round().clamp(0, projects.length - 1);

    return SizedBox(
      height: viewportHeight,
      width: double.infinity,
      child: Container(
        color: AppColors.background,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 56),
            SectionContainer(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '03  /  SELECTED PROJECTS',
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.electricBlueLight,
                                    letterSpacing: 2.2,
                                  ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Production Applications.',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(
                                fontSize: Responsive.fluid(
                                  context,
                                  min: 34,
                                  max: 52,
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
                        style: Theme.of(context)
                            .textTheme
                            .labelLarge
                            ?.copyWith(color: AppColors.textSecondary),
                      ),
                      const SizedBox(width: 16),
                      Container(
                        width: 140,
                        height: 3,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(3),
                        ),
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: progress.clamp(0.05, 1.0),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: AppColors.accentGradient,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Expanded(
              child: ClipRect(
                child: OverflowBox(
                  alignment: Alignment.centerLeft,
                  maxWidth: double.infinity,
                  child: Transform.translate(
                    offset: Offset(horizontalPad + currentX, 0),
                    child: Row(
                      children: List.generate(projects.length, (i) {
                        final itemProgress =
                            (progress * (projects.length - 1) - i)
                                .abs()
                                .clamp(0.0, 1.0);
                        final scale = 1.0 - itemProgress * 0.05;
                        final opacity = 1.0 - itemProgress * 0.35;

                        return Padding(
                          padding: EdgeInsets.only(
                            right: i < projects.length - 1 ? cardGap : 0,
                          ),
                          child: Transform.scale(
                            scale: scale,
                            child: Opacity(
                              opacity: opacity,
                              child: SizedBox(
                                width: cardWidth,
                                child: ProjectShowcase(
                                  project: projects[i],
                                  scrollProgress: progress,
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
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _ProjectsPinnedDelegate oldDelegate) {
    return oldDelegate.viewportHeight != viewportHeight ||
        oldDelegate.scrollableSpan != scrollableSpan ||
        oldDelegate.cardWidth != cardWidth ||
        oldDelegate.maxHorizontalTranslate != maxHorizontalTranslate;
  }
}

class _MobileProjectsLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final projects = ProjectsData.projects;
    return Container(
      width: double.infinity,
      color: AppColors.background,
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: SectionContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ScrollReveal(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '03  /  SELECTED PROJECTS',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.electricBlueLight,
                          letterSpacing: 2.2,
                        ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Production Applications.',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontSize: Responsive.fluid(context, min: 30, max: 44),
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),
            ...List.generate(projects.length, (index) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index < projects.length - 1 ? 24 : 0,
                ),
                child: ScrollReveal(
                  delay: const Duration(milliseconds: 60),
                  child: ProjectShowcase(
                    project: projects[index],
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
