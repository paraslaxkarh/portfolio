import 'package:flutter/material.dart';
import 'package:portfolio/app/constants/app_constants.dart';
import 'package:portfolio/app/theme/app_theme.dart';
import 'package:portfolio/core/animations/scroll_reveal.dart';
import 'package:portfolio/core/responsive/responsive.dart';

/// Interactive technical universe displaying skills across 5 engineering domains
/// without percentage bars.
class ExpertiseSection extends StatefulWidget {
  const ExpertiseSection({super.key});

  @override
  State<ExpertiseSection> createState() => _ExpertiseSectionState();
}

class _ExpertiseSectionState extends State<ExpertiseSection> {
  int? _selectedCategory;
  String? _hoveredSkill;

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
                    '02  /  TECHNICAL EXPERTISE',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.electricBlueLight,
                          letterSpacing: 2.2,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'A Full-Spectrum Mobile\nEngineering Stack.',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontSize: Responsive.fluid(context, min: 32, max: 56),
                        ),
                  ),
                  const SizedBox(height: 14),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 620),
                    child: Text(
                      'Select a domain to focus or hover any technology to explore the ecosystem powering production apps.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: isMobile ? 36 : 52),

            // Interactive category filter pills
            ScrollReveal(
              delay: const Duration(milliseconds: 100),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _CategoryFilterPill(
                    label: 'All Domains',
                    selected: _selectedCategory == null,
                    onTap: () => setState(() => _selectedCategory = null),
                  ),
                  ...List.generate(AppConstants.skillCategories.length, (i) {
                    return _CategoryFilterPill(
                      label: AppConstants.skillCategories[i].title,
                      selected: _selectedCategory == i,
                      onTap: () => setState(() {
                        _selectedCategory = _selectedCategory == i ? null : i;
                      }),
                    );
                  }),
                ],
              ),
            ),

            SizedBox(height: isMobile ? 32 : 44),

            // Categories grid
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 960
                    ? 3
                    : (constraints.maxWidth >= 620 ? 2 : 1);
                const spacing = 20.0;
                final cardWidth =
                    (constraints.maxWidth - spacing * (columns - 1)) / columns;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: List.generate(
                    AppConstants.skillCategories.length,
                    (index) {
                      final cat = AppConstants.skillCategories[index];
                      final dimmed = _selectedCategory != null &&
                          _selectedCategory != index;

                      return SizedBox(
                        width: cardWidth,
                        child: ScrollReveal(
                          delay: Duration(milliseconds: 70 * index),
                          child: AnimatedOpacity(
                            duration: const Duration(milliseconds: 260),
                            opacity: dimmed ? 0.32 : 1.0,
                            child: _SkillCategoryCard(
                              category: cat,
                              index: index,
                              hoveredSkill: _hoveredSkill,
                              onSkillHover: (s) =>
                                  setState(() => _hoveredSkill = s),
                            ),
                          ),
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

class _CategoryFilterPill extends StatelessWidget {
  const _CategoryFilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            gradient: selected ? AppColors.accentGradient : null,
            color: selected ? null : Colors.white.withValues(alpha: 0.04),
            border: Border.all(
              color: selected
                  ? Colors.transparent
                  : AppColors.borderSubtle,
            ),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: selected ? Colors.white : AppColors.textSecondary,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                ),
          ),
        ),
      ),
    );
  }
}

class _SkillCategoryCard extends StatefulWidget {
  const _SkillCategoryCard({
    required this.category,
    required this.index,
    required this.hoveredSkill,
    required this.onSkillHover,
  });

  final SkillCategory category;
  final int index;
  final String? hoveredSkill;
  final ValueChanged<String?> onSkillHover;

  @override
  State<_SkillCategoryCard> createState() => _SkillCategoryCardState();
}

class _SkillCategoryCardState extends State<_SkillCategoryCard> {
  bool _cardHovered = false;

  @override
  Widget build(BuildContext context) {
    final accent =
        widget.index.isEven ? AppColors.electricBlue : AppColors.violet;

    return MouseRegion(
      onEnter: (_) => setState(() => _cardHovered = true),
      onExit: (_) => setState(() => _cardHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: AppColors.backgroundElevated,
          border: Border.all(
            color: _cardHovered
                ? accent.withValues(alpha: 0.48)
                : AppColors.borderSubtle,
          ),
          boxShadow: _cardHovered
              ? [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.14),
                    blurRadius: 36,
                    spreadRadius: -10,
                  ),
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '0${widget.index + 1}',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: accent,
                        fontSize: 12,
                      ),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: _cardHovered ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: accent.withValues(alpha: _cardHovered ? 0.9 : 0.4),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              widget.category.title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontSize: 20,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              widget.category.subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textMuted,
                    fontSize: 13,
                  ),
            ),
            const SizedBox(height: 22),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: widget.category.skills.map((skill) {
                final isHovered = widget.hoveredSkill == skill;
                return MouseRegion(
                  onEnter: (_) => widget.onSkillHover(skill),
                  onExit: (_) => widget.onSkillHover(null),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    transform: Matrix4.translationValues(
                      0,
                      isHovered ? -3 : 0,
                      0,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: isHovered
                          ? accent.withValues(alpha: 0.18)
                          : Colors.white.withValues(alpha: 0.04),
                      border: Border.all(
                        color: isHovered
                            ? accent.withValues(alpha: 0.7)
                            : AppColors.borderSubtle,
                      ),
                      boxShadow: isHovered
                          ? [
                              BoxShadow(
                                color: accent.withValues(alpha: 0.3),
                                blurRadius: 16,
                                spreadRadius: -4,
                              ),
                            ]
                          : null,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isHovered
                                ? Colors.white
                                : accent.withValues(alpha: 0.75),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            skill,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: isHovered
                                          ? Colors.white
                                          : AppColors.textPrimary,
                                      fontWeight: FontWeight.w500,
                                    ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
