import 'package:flutter/material.dart';
import 'package:portfolio/app/constants/app_constants.dart';
import 'package:portfolio/app/theme/app_theme.dart';
import 'package:portfolio/core/animations/scroll_reveal.dart';
import 'package:portfolio/core/responsive/responsive.dart';

/// Engineering Mindset section highlighting architectural and leadership pillars.
class MindsetSection extends StatelessWidget {
  const MindsetSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      color: AppColors.background,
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
                    '05  /  ENGINEERING MINDSET',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.violetLight,
                          letterSpacing: 2.2,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Principles Behind\nEvery Release.',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontSize: Responsive.fluid(context, min: 32, max: 54),
                        ),
                  ),
                ],
              ),
            ),
            SizedBox(height: isMobile ? 36 : 52),
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 960
                    ? 3
                    : (constraints.maxWidth >= 600 ? 2 : 1);
                const spacing = 20.0;
                final cardWidth =
                    (constraints.maxWidth - spacing * (columns - 1)) / columns;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: List.generate(
                    AppConstants.mindsetPillars.length,
                    (index) {
                      final pillar = AppConstants.mindsetPillars[index];
                      return SizedBox(
                        width: cardWidth,
                        child: ScrollReveal(
                          delay: Duration(milliseconds: 65 * index),
                          child: _MindsetCard(pillar: pillar, index: index),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _MindsetCard extends StatefulWidget {
  const _MindsetCard({required this.pillar, required this.index});

  final MindsetPillar pillar;
  final int index;

  @override
  State<_MindsetCard> createState() => _MindsetCardState();
}

class _MindsetCardState extends State<_MindsetCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final accent =
        widget.index.isEven ? AppColors.electricBlue : AppColors.violet;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: AppColors.backgroundElevated,
          border: Border.all(
            color: _hovered
                ? accent.withValues(alpha: 0.45)
                : AppColors.borderSubtle,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: (bounds) =>
                  AppColors.accentGradient.createShader(bounds),
              child: Text(
                widget.pillar.index,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              widget.pillar.title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 19,
                  ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.pillar.description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 14.5,
                    color: AppColors.textSecondary,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
