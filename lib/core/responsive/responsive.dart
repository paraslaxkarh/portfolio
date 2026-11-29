import 'package:flutter/material.dart';

enum DeviceScreenType { mobile, tablet, desktop }

/// Responsive utilities and breakpoints for desktop, tablet, and mobile.
class Responsive {
  const Responsive._();

  static const double mobileMaxWidth = 720;
  static const double tabletMaxWidth = 1120;

  static DeviceScreenType screenType(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < mobileMaxWidth) return DeviceScreenType.mobile;
    if (width < tabletMaxWidth) return DeviceScreenType.tablet;
    return DeviceScreenType.desktop;
  }

  static bool isMobile(BuildContext context) =>
      screenType(context) == DeviceScreenType.mobile;

  static bool isTablet(BuildContext context) =>
      screenType(context) == DeviceScreenType.tablet;

  static bool isDesktop(BuildContext context) =>
      screenType(context) == DeviceScreenType.desktop;

  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < mobileMaxWidth) return 20;
    if (width < tabletMaxWidth) return 44;
    if (width < 1440) return 72;
    return 112;
  }

  static double maxContentWidth(BuildContext context) => 1280;

  /// Linearly interpolates a value between [min] and [max] based on viewport width.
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

  /// Whether reduced motion is requested by the user/platform.
  static bool reduceMotion(BuildContext context) {
    return MediaQuery.maybeDisableAnimationsOf(context) ?? false;
  }
}

/// Constrains content to a centered max width with responsive horizontal padding.
class SectionContainer extends StatelessWidget {
  const SectionContainer({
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
            horizontal: Responsive.horizontalPadding(context),
            vertical: verticalPadding,
          ),
          child: child,
        ),
      ),
    );
  }
}
