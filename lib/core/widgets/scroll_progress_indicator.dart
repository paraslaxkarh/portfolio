import 'package:flutter/material.dart';
import 'package:portfolio/app/routing/section_routes.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';

/// Vertical architectural telemetry rail showing active section & scroll depth.
class ScrollProgressIndicator extends StatelessWidget {
  const ScrollProgressIndicator({
    super.key,
    required this.scrollController,
    required this.activeSectionIndex,
    required this.onSelectSection,
  });

  final ScrollController scrollController;
  final int activeSectionIndex;
  final ValueChanged<int> onSelectSection;

  @override
  Widget build(BuildContext context) {
    if (ResponsiveLayout.isMobile(context)) return const SizedBox.shrink();

    return AnimatedBuilder(
      animation: scrollController,
      builder: (context, _) {
        double ratio = 0.0;
        if (scrollController.positions.isNotEmpty) {
          final pos = scrollController.positions.last;
          if (pos.hasContentDimensions && pos.maxScrollExtent > 0) {
            ratio = (pos.pixels / pos.maxScrollExtent).clamp(0.0, 1.0);
          }
        }

        final activeSection = PortfolioSection.values[
            activeSectionIndex.clamp(0, PortfolioSection.values.length - 1)];

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${activeSection.code} // ${activeSection.label}',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontSize: 10,
                    color: ArchitectureColors.electricBlueSoft,
                    letterSpacing: 1.8,
                  ),
            ),
            const SizedBox(height: 12),
            Container(
              width: 2,
              height: 110,
              color: ArchitectureColors.hairline,
              alignment: Alignment.topCenter,
              child: FractionallySizedBox(
                heightFactor: ratio.clamp(0.06, 1.0),
                child: Container(color: ArchitectureColors.electricBlue),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              '${(ratio * 100).round().toString().padLeft(2, '0')}%',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontSize: 10,
                    color: ArchitectureColors.mutedSteel,
                  ),
            ),
          ],
        );
      },
    );
  }
}
