import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/constants/portfolio_data.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';
import 'package:portfolio/features/about/painters/architectural_tunnel.dart';

/// Environment 01: ENTER MY MIND — Pinned architectural tunnel & progressive story.
class EnterMyMindSliver extends StatelessWidget {
  const EnterMyMindSliver({super.key});

  @override
  Widget build(BuildContext context) {
    final viewportHeight = MediaQuery.sizeOf(context).height;
    final isMobile = ResponsiveLayout.isMobile(context);
    final scrollableSpan =
        (isMobile ? viewportHeight * 1.6 : viewportHeight * 2.1)
            .clamp(500.0, 3400.0);

    return SliverMainAxisGroup(
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: _MindTunnelDelegate(
            viewportHeight: viewportHeight,
            scrollableSpan: scrollableSpan,
            isMobile: isMobile,
          ),
        ),
      ],
    );
  }
}

class _MindTunnelDelegate extends SliverPersistentHeaderDelegate {
  _MindTunnelDelegate({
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
    final beats = PortfolioData.mindStoryBeats;
    final activeBeat = (progress * beats.length).floor().clamp(0, beats.length - 1);
    final localT = ((progress * beats.length) - activeBeat).clamp(0.0, 1.0);

    return SizedBox(
      height: viewportHeight,
      width: double.infinity,
      child: Container(
        color: ArchitectureColors.obsidian,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: ArchitecturalTunnel(progress: progress),
            ),
            // Subtle dark radial vignette for high-contrast typography readability
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      radius: 0.9,
                      colors: [
                        ArchitectureColors.obsidian.withValues(alpha: 0.72),
                        ArchitectureColors.obsidian.withValues(alpha: 0.25),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            ArchitecturalContainer(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          '01 // ENTER MY MIND',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: ArchitectureColors.electricBlueSoft,
                                    letterSpacing: 2.2,
                                  ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'DEPTH 0${activeBeat + 1} / 0${beats.length}',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: ArchitectureColors.metallicSilver,
                            ),
                      ),
                    ],
                  ),
                  SizedBox(height: isMobile ? 28 : 42),
                  _DepthWordReveal(
                    text: beats[activeBeat],
                    progress: ResponsiveLayout.reduceMotion(context)
                        ? 1.0
                        : (localT * 1.45).clamp(0.0, 1.0),
                    fontSize: ResponsiveLayout.fluid(context, min: 23, max: 46),
                  ),
                  SizedBox(height: isMobile ? 28 : 42),
                  Row(
                    children: List.generate(beats.length, (i) {
                      final active = i == activeBeat;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        margin: const EdgeInsets.only(right: 8),
                        width: active ? 28 : 10,
                        height: 2,
                        color: active
                            ? ArchitectureColors.electricBlue
                            : ArchitectureColors.hairlineBright,
                      );
                    }),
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
  bool shouldRebuild(covariant _MindTunnelDelegate oldDelegate) {
    return oldDelegate.viewportHeight != viewportHeight ||
        oldDelegate.scrollableSpan != scrollableSpan ||
        oldDelegate.isMobile != isMobile;
  }
}

class _DepthWordReveal extends StatelessWidget {
  const _DepthWordReveal({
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
    return Wrap(
      spacing: fontSize * 0.28,
      runSpacing: fontSize * 0.2,
      children: List.generate(words.length, (i) {
        final threshold = i / words.length;
        final alpha = ((progress - threshold * 0.65) / 0.35).clamp(0.2, 1.0);
        return Text(
          words[i],
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontSize: fontSize,
                height: 1.24,
                fontWeight: FontWeight.w600,
                color: ArchitectureColors.warmWhite.withValues(alpha: alpha),
              ),
        );
      }),
    );
  }
}
