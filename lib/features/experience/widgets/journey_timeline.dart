import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/constants/portfolio_data.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';

/// Interactive architectural light-path timeline with expandable milestones.
class JourneyTimeline extends StatefulWidget {
  const JourneyTimeline({super.key, required this.milestones});

  final List<EvolutionMilestone> milestones;

  @override
  State<JourneyTimeline> createState() => _JourneyTimelineState();
}

class _JourneyTimelineState extends State<JourneyTimeline> {
  final Set<int> _expanded = {0, 1};

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final railWidth = isMobile ? 24.0 : 40.0;
    final railGap = isMobile ? 12.0 : 24.0;

    return Column(
      children: List.generate(widget.milestones.length, (index) {
        final item = widget.milestones[index];
        final isLast = index == widget.milestones.length - 1;
        final isExpanded = _expanded.contains(index);

        return Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              width: railWidth,
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: ArchitectureColors.obsidian,
                      border: Border.all(
                        color: ArchitectureColors.electricBlue,
                        width: 2,
                      ),
                    ),
                  ),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 1.5,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              ArchitectureColors.electricBlue
                                  .withValues(alpha: 0.7),
                              ArchitectureColors.hairline,
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: railWidth + railGap,
                bottom: isLast ? 0 : 32,
              ),
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isExpanded) {
                        _expanded.remove(index);
                      } else {
                        _expanded.add(index);
                      }
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 240),
                    padding: EdgeInsets.all(isMobile ? 20 : 30),
                    decoration: BoxDecoration(
                      color: ArchitectureColors.iridescentSurface,
                      border: Border.all(
                        color: isExpanded
                            ? ArchitectureColors.hairlineBright
                            : ArchitectureColors.hairline,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${item.phase}  //  ${item.dateLabel}',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: ArchitectureColors.electricBlueSoft,
                                    fontSize: 10.5,
                                  ),
                            ),
                            Icon(
                              isExpanded
                                  ? Icons.remove_rounded
                                  : Icons.add_rounded,
                              size: 18,
                              color: ArchitectureColors.metallicSilver,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          item.organization,
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(
                                fontSize: ResponsiveLayout.fluid(
                                  context,
                                  min: 20,
                                  max: 30,
                                ),
                              ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.role,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: ArchitectureColors.warmWhite,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        AnimatedCrossFade(
                          duration: const Duration(milliseconds: 240),
                          crossFadeState: isExpanded
                              ? CrossFadeState.showFirst
                              : CrossFadeState.showSecond,
                          firstChild: Padding(
                            padding: const EdgeInsets.only(top: 18),
                            child: Column(
                              children: item.highlights.map((bullet) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Padding(
                                        padding: EdgeInsets.only(top: 8),
                                        child: SizedBox(
                                          width: 5,
                                          height: 5,
                                          child: DecoratedBox(
                                            decoration: BoxDecoration(
                                              color: ArchitectureColors
                                                  .electricBlue,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          bullet,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(fontSize: 15),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          secondChild: const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
