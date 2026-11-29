import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/app_theme.dart';
import 'package:portfolio/core/responsive/responsive.dart';

class NavItem {
  const NavItem({required this.label, required this.sectionIndex});

  final String label;
  final int sectionIndex;
}

/// Minimal floating glassmorphic navigation bar with responsive mobile menu.
class AnimatedNavigation extends StatelessWidget {
  const AnimatedNavigation({
    super.key,
    required this.items,
    required this.activeIndex,
    required this.isScrolled,
    required this.onSelect,
  });

  final List<NavItem> items;
  final int activeIndex;
  final bool isScrolled;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 16 : 32,
          vertical: 14,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 280),
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 18 : 24,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: isScrolled
                        ? const Color(0xCC0D0D12)
                        : const Color(0x660D0D12),
                    border: Border.all(
                      color: isScrolled
                          ? AppColors.borderMedium
                          : AppColors.borderSubtle,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _LogoMark(onTap: () => onSelect(0)),
                      if (!isMobile)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: items.map((item) {
                            final active = item.sectionIndex == activeIndex;
                            return _NavLink(
                              label: item.label,
                              active: active,
                              onTap: () => onSelect(item.sectionIndex),
                            );
                          }).toList(),
                        )
                      else
                        IconButton(
                          tooltip: 'Open navigation menu',
                          onPressed: () => _openMobileSheet(context),
                          icon: const Icon(
                            Icons.menu_rounded,
                            color: AppColors.textPrimary,
                            size: 22,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openMobileSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'NAVIGATION',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                const SizedBox(height: 16),
                ...items.map((item) {
                  final active = item.sectionIndex == activeIndex;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      item.label,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: active
                                ? AppColors.electricBlueLight
                                : AppColors.textPrimary,
                          ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_rounded,
                      size: 18,
                      color: active
                          ? AppColors.electricBlueLight
                          : AppColors.textMuted,
                    ),
                    onTap: () {
                      Navigator.of(sheetContext).pop();
                      onSelect(item.sectionIndex);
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

class _LogoMark extends StatelessWidget {
  const _LogoMark({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.accentGradient,
              ),
              alignment: Alignment.center,
              child: Text(
                'P',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0,
                    ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              'PARAS LAXKAR',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontSize: 12,
                    letterSpacing: 1.8,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 180),
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontSize: 13.5,
                      fontWeight:
                          widget.active ? FontWeight.w600 : FontWeight.w400,
                      color: widget.active || _hovered
                          ? Colors.white
                          : AppColors.textSecondary,
                    ),
                child: Text(widget.label),
              ),
              const SizedBox(height: 3),
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                height: 2,
                width: widget.active ? 16 : (_hovered ? 8 : 0),
                decoration: BoxDecoration(
                  gradient: AppColors.accentGradient,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
