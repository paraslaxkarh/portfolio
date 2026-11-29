import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/animations/scroll_reveal_block.dart';
import 'package:portfolio/core/constants/portfolio_data.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';
import 'package:portfolio/features/experience/widgets/journey_timeline.dart';

/// Environment 04: EVOLUTION OF AN ENGINEER.
class EvolutionSection extends StatelessWidget {
  const EvolutionSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return Container(
      width: double.infinity,
      color: ArchitectureColors.obsidian,
      padding: EdgeInsets.symmetric(vertical: isMobile ? 80 : 128),
      child: ArchitecturalContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ScrollRevealBlock(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '04 // EVOLUTION OF AN ENGINEER',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: ArchitectureColors.electricBlueSoft,
                          letterSpacing: 2.2,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'From Independent Discovery\nto Production Ownership.',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontSize:
                              ResponsiveLayout.fluid(context, min: 30, max: 52),
                        ),
                  ),
                ],
              ),
            ),
            SizedBox(height: isMobile ? 36 : 56),
            ScrollRevealBlock(
              delay: const Duration(milliseconds: 100),
              child: JourneyTimeline(milestones: PortfolioData.milestones),
            ),
            SizedBox(height: isMobile ? 44 : 64),
            ScrollRevealBlock(
              child: Text(
                'ACADEMIC FOUNDATION // EDUCATION',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: ArchitectureColors.electricBlueSoft,
                      letterSpacing: 2.0,
                    ),
              ),
            ),
            const SizedBox(height: 18),
            LayoutBuilder(
              builder: (context, constraints) {
                final twoCols = constraints.maxWidth >= 720;
                const spacing = 20.0;
                final width = twoCols
                    ? (constraints.maxWidth - spacing) / 2
                    : constraints.maxWidth;
                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: PortfolioData.education.map((edu) {
                    return SizedBox(
                      width: width,
                      child: ScrollRevealBlock(
                        child: Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: ArchitectureColors.iridescentSurface,
                            border: Border.all(
                              color: ArchitectureColors.hairline,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                edu.date,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color:
                                          ArchitectureColors.electricBlueSoft,
                                    ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                edu.degree,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(fontSize: 18),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                edu.institution,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
