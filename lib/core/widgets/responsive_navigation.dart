import 'package:flutter/material.dart';
import 'package:portfolio/app/routing/section_routes.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/constants/portfolio_data.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';
import 'package:portfolio/core/widgets/magnetic_interaction.dart';

/// Minimal architectural top bar with magnetic navigation and mobile drawer.
class ResponsiveNavigation extends StatelessWidget {
  const ResponsiveNavigation({
    super.key,
    required this.activeSectionIndex,
    required this.isScrolled,
    required this.onSelectSection,
  });

  final int activeSectionIndex;
  final bool isScrolled;
  final ValueChanged<int> onSelectSection;

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final navSections = PortfolioSection.values
        .where((s) => s != PortfolioSection.awakening)
        .toList();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      decoration: BoxDecoration(
        color: isScrolled
            ? ArchitectureColors.obsidian.withValues(alpha: 0.9)
            : Colors.transparent,
        border: Border(
          bottom: BorderSide(
            color: isScrolled
                ? ArchitectureColors.hairline
                : Colors.transparent,
          ),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ResponsiveLayout.gutter(context),
            vertical: 14,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MagneticInteraction(
                onTap: () => onSelectSection(0),
                semanticLabel: 'Return to PARAS.EXE Awakening',
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      color: ArchitectureColors.electricBlue,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      PortfolioData.systemName,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontSize: 13,
                            letterSpacing: 2.2,
                            color: ArchitectureColors.warmWhite,
                          ),
                    ),
                  ],
                ),
              ),
              if (!isMobile)
                Flexible(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: navSections.map((section) {
                        final active =
                            section.sectionIndex == activeSectionIndex;
                        return _NavItemButton(
                          section: section,
                          active: active,
                          onTap: () => onSelectSection(section.sectionIndex),
                        );
                      }).toList(),
                    ),
                  ),
                )
              else
                IconButton(
                  tooltip: 'Open navigation',
                  onPressed: () => _openMobileMenu(context, navSections),
                  icon: const Icon(
                    Icons.segment_rounded,
                    color: ArchitectureColors.warmWhite,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _openMobileMenu(
    BuildContext context,
    List<PortfolioSection> sections,
  ) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: ArchitectureColors.obsidianElevated,
      shape: const RoundedRectangleBorder(
        side: BorderSide(color: ArchitectureColors.hairline),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetCtx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${PortfolioData.systemName} // DIRECTORY',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: ArchitectureColors.electricBlueSoft,
                      ),
                ),
                const SizedBox(height: 16),
                ...sections.map((section) {
                  final active = section.sectionIndex == activeSectionIndex;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Text(
                      section.code,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: active
                                ? ArchitectureColors.electricBlueSoft
                                : ArchitectureColors.mutedSteel,
                          ),
                    ),
                    title: Text(
                      section.label,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontSize: 13,
                            color: active
                                ? ArchitectureColors.warmWhite
                                : ArchitectureColors.metallicSilver,
                          ),
                    ),
                    trailing: Icon(
                      Icons.north_east_rounded,
                      size: 16,
                      color: active
                          ? ArchitectureColors.electricBlue
                          : ArchitectureColors.mutedSteel,
                    ),
                    onTap: () {
                      Navigator.of(sheetCtx).pop();
                      onSelectSection(section.sectionIndex);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _NavItemButton extends StatefulWidget {
  const _NavItemButton({
    required this.section,
    required this.active,
    required this.onTap,
  });

  final PortfolioSection section;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_NavItemButton> createState() => _NavItemButtonState();
}

class _NavItemButtonState extends State<_NavItemButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MagneticInteraction(
      onTap: widget.onTap,
      strength: 0.18,
      semanticLabel: 'Navigate to ${widget.section.label}',
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.section.code,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 10,
                      color: widget.active
                          ? ArchitectureColors.electricBlueSoft
                          : ArchitectureColors.mutedSteel,
                    ),
              ),
              const SizedBox(width: 6),
              Text(
                widget.section.label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 11,
                      letterSpacing: 1.3,
                      color: widget.active || _hovered
                          ? ArchitectureColors.warmWhite
                          : ArchitectureColors.metallicSilver,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
