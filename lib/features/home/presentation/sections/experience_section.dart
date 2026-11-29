import 'package:flutter/material.dart';
import 'package:portfolio/app/constants/app_constants.dart';
import 'package:portfolio/app/theme/app_theme.dart';
import 'package:portfolio/core/animations/scroll_reveal.dart';
import 'package:portfolio/core/responsive/responsive.dart';

/// Animated professional experience timeline for Nordem Technology and Deorwine Infotech.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      color: AppColors.backgroundElevated,
      padding: EdgeInsets.symmetric(vertical: isMobile ? 80 : 128),
      child: SectionContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ScrollReveal(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '04  /  EXPERIENCE',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.electricBlueLight,
                          letterSpacing: 2.2,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '6+ Years of Shipping\nProduction Software.',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontSize: Responsive.fluid(context, min: 32, max: 54),
                        ),
                  ),
                ],
              ),
            ),
            SizedBox(height: isMobile ? 40 : 60),
            ...List.generate(AppConstants.experiences.length, (index) {
              final item = AppConstants.experiences[index];
              final isLast = index == AppConstants.experiences.length - 1;
              return ScrollReveal(
                delay: Duration(milliseconds: 120 * index),
                child: _TimelineEntry(item: item, index: index, isLast: isLast),
              );
            }),
            SizedBox(height: isMobile ? 48 : 64),
            ScrollReveal(
              child: Text(
                'EDUCATION',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.violetLight,
                      letterSpacing: 2.2,
                    ),
              ),
            ),
            const SizedBox(height: 20),
            LayoutBuilder(
              builder: (context, constraints) {
                final twoCols = constraints.maxWidth >= 720;
                const spacing = 20.0;
                final cardWidth = twoCols
                    ? (constraints.maxWidth - spacing) / 2
                    : constraints.maxWidth;
                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: AppConstants.education.map((edu) {
                    return SizedBox(
                      width: cardWidth,
                      child: ScrollReveal(
                        child: Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: AppColors.surface,
                            border: Border.all(color: AppColors.borderSubtle),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                edu.period,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: AppColors.electricBlueLight,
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

class _TimelineEntry extends StatefulWidget {
  const _TimelineEntry({
    required this.item,
    required this.index,
    required this.isLast,
  });

  final ExperienceItem item;
  final int index;
  final bool isLast;

  @override
  State<_TimelineEntry> createState() => _TimelineEntryState();
}

class _TimelineEntryState extends State<_TimelineEntry> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final accent =
        widget.index == 0 ? AppColors.electricBlue : AppColors.violet;

    final railWidth = isMobile ? 28.0 : 44.0;
    final railGap = isMobile ? 12.0 : 24.0;

    return Stack(
      children: [
        // Timeline rail stretched to match card height without IntrinsicHeight
        Positioned(
          left: 0,
          top: 0,
          bottom: 0,
          width: railWidth,
          child: Column(
            children: [
              const SizedBox(height: 8),
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.backgroundElevated,
                  border: Border.all(color: accent, width: 2.5),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.45),
                      blurRadius: 12,
                    ),
                  ],
                ),
              ),
              if (!widget.isLast)
                Expanded(
                  child: Container(
                    width: 1.5,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          accent.withValues(alpha: 0.55),
                          AppColors.borderSubtle,
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        // Content card
        Padding(
          padding: EdgeInsets.only(
            left: railWidth + railGap,
            bottom: widget.isLast ? 0 : 40,
          ),
          child: MouseRegion(
            onEnter: (_) => setState(() => _hovered = true),
            onExit: (_) => setState(() => _hovered = false),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 260),
              padding: EdgeInsets.all(isMobile ? 22 : 32),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                color: AppColors.surface,
                border: Border.all(
                  color: _hovered
                      ? accent.withValues(alpha: 0.48)
                      : AppColors.borderSubtle,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        widget.item.company,
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              fontSize:
                                  Responsive.fluid(context, min: 22, max: 30),
                            ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: accent.withValues(alpha: 0.12),
                          border: Border.all(
                            color: accent.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Text(
                          widget.item.period,
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.textPrimary,
                                    fontSize: 11,
                                    letterSpacing: 0.8,
                                  ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${widget.item.role}  ·  ${widget.item.location}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: accent == AppColors.electricBlue
                              ? AppColors.electricBlueLight
                              : AppColors.violetLight,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  const SizedBox(height: 22),
                  ...widget.item.highlights.map((bullet) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Container(
                              width: 5,
                              height: 5,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: accent,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              bullet,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(fontSize: 15.5),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
