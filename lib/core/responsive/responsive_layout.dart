import 'package:flutter/material.dart';

enum ViewportTier { mobile, tablet, desktop }

class ResponsiveLayout {
  const ResponsiveLayout._();

  static const double mobileBreakpoint = 720;
  static const double tabletBreakpoint = 1120;

  static ViewportTier tier(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w < mobileBreakpoint) return ViewportTier.mobile;
    if (w < tabletBreakpoint) return ViewportTier.tablet;
    return ViewportTier.desktop;
  }

  static bool isMobile(BuildContext context) =>
      tier(context) == ViewportTier.mobile;

  static bool isTablet(BuildContext context) =>
      tier(context) == ViewportTier.tablet;

  static bool isDesktop(BuildContext context) =>
      tier(context) == ViewportTier.desktop;

  static double gutter(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    if (w < mobileBreakpoint) return 20;
    if (w < tabletBreakpoint) return 44;
    if (w < 1440) return 76;
    return 112;
  }

  static double fluid(
    BuildContext context, {
    required double min,
    required double max,
    double minWidth = 375,
    double maxWidth = 1440,
  }) {
    final w = MediaQuery.sizeOf(context).width;
    final t = ((w - minWidth) / (maxWidth - minWidth)).clamp(0.0, 1.0);
    return min + (max - min) * t;
  }

  static bool reduceMotion(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;
}

class ArchitecturalContainer extends StatelessWidget {
  const ArchitecturalContainer({
    super.key,
    required this.child,
    this.maxWidth = 1280,
    this.verticalPadding = 0,
  });

  final Widget child;
  final double maxWidth;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ResponsiveLayout.gutter(context),
            vertical: verticalPadding,
          ),
          child: child,
        ),
      ),
    );
  }
}
