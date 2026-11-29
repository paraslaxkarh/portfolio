import 'package:flutter/material.dart';
import 'package:portfolio/app/constants/app_constants.dart';
import 'package:portfolio/app/theme/app_theme.dart';
import 'package:portfolio/core/responsive/responsive.dart';

/// Apple-style pinned scroll storytelling section using native SliverMainAxisGroup
/// + SliverPersistentHeader shrinkOffset for zero-jitter pinning on Flutter Web.
class AboutSectionSliver extends StatelessWidget {
  const AboutSectionSliver({super.key});

  @override
  Widget build(BuildContext context) {
    final viewportHeight = MediaQuery.sizeOf(context).height;
    final isMobile = Responsive.isMobile(context);
    final scrollableSpan =
        (isMobile ? viewportHeight * 1.3 : viewportHeight * 1.7)
            .clamp(400.0, 3000.0);

    return SliverMainAxisGroup(
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: _AboutPinnedDelegate(
            viewportHeight: viewportHeight,
            scrollableSpan: scrollableSpan,
            isMobile: isMobile,
          ),
        ),
      ],
    );
  }
}

class _AboutPinnedDelegate extends SliverPersistentHeaderDelegate {
  _AboutPinnedDelegate({
    required this.viewportHeight,
    required this.scrollableSpan,
    required this.isMobile,
  });

  final double viewportHeight;
  final double scrollableSpan;
  final bool isMobile;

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
    final progress = (shrinkOffset / scrollableSpan).clamp(0.0, 1.0);
    final activeParagraph = (progress * 3).floor().clamp(0, 2);
    final localT = ((progress * 3) - activeParagraph).clamp(0.0, 1.0);

    final bgColor = Color.lerp(
      AppColors.background,
      activeParagraph == 1
          ? const Color(0xFF070B16)
          : (activeParagraph == 2
              ? const Color(0xFF0B0716)
              : AppColors.background),
      0.85,
    )!;

    return SizedBox(
      height: viewportHeight,
      width: double.infinity,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 350),
        color: bgColor,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              right: -120 + progress * 180,
              top: viewportHeight * 0.18 - progress * 60,
              child: IgnorePointer(
                child: Container(
                  width: 420,
                  height: 420,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        (activeParagraph.isEven
                                ? AppColors.electricBlue
                                : AppColors.violet)
                            .withValues(alpha: 0.12),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SectionContainer(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          '01  /  THE STORY',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.electricBlueLight,
                                    letterSpacing: 2.2,
                                  ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      _StoryProgressDots(activeIndex: activeParagraph),
                    ],
                  ),
                  SizedBox(height: isMobile ? 28 : 44),
                  _WordScrubParagraph(
                    text: AppConstants.aboutParagraphs[activeParagraph],
                    progress: Responsive.reduceMotion(context)
                        ? 1.0
                        : (localT * 1.35).clamp(0.0, 1.0),
                    fontSize: Responsive.fluid(context, min: 24, max: 48),
                  ),
                  SizedBox(height: isMobile ? 28 : 42),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Container(
                      height: 2,
                      width: isMobile ? 160 : 240,
                      color: Colors.white.withValues(alpha: 0.08),
                      alignment: Alignment.centerLeft,
                      child: FractionallySizedBox(
                        widthFactor: progress.clamp(0.04, 1.0),
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: AppColors.accentGradient,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _AboutPinnedDelegate oldDelegate) {
    return oldDelegate.viewportHeight != viewportHeight ||
        oldDelegate.scrollableSpan != scrollableSpan ||
        oldDelegate.isMobile != isMobile;
  }
}

class _WordScrubParagraph extends StatelessWidget {
  const _WordScrubParagraph({
    required this.text,
    required this.progress,
    required this.fontSize,
  });

  final String text;
  final double progress;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final words = text.split(' ');
    final count = words.length;

    return Wrap(
      spacing: fontSize * 0.28,
      runSpacing: fontSize * 0.22,
      children: List.generate(count, (i) {
        final threshold = i / count;
        final wordAlpha =
            ((progress - threshold * 0.72) / 0.28).clamp(0.18, 1.0);

        return Text(
          words[i],
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontSize: fontSize,
                height: 1.24,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.8,
                color: AppColors.textPrimary.withValues(alpha: wordAlpha),
              ),
        );
      }),
    );
  }
}

class _StoryProgressDots extends StatelessWidget {
  const _StoryProgressDots({required this.activeIndex});

  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '0${activeIndex + 1} / 03',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
        const SizedBox(width: 14),
        ...List.generate(3, (i) {
          final isActive = i == activeIndex;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 240),
            margin: const EdgeInsets.only(left: 6),
            width: isActive ? 22 : 6,
            height: 6,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              gradient: isActive ? AppColors.accentGradient : null,
              color: isActive ? null : Colors.white.withValues(alpha: 0.2),
            ),
          );
        }),
      ],
    );
  }
}
