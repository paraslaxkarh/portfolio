import 'package:flutter/material.dart';
import 'package:portfolio/app/constants/app_constants.dart';
import 'package:portfolio/app/theme/app_theme.dart';
import 'package:portfolio/core/animations/animated_gradient_background.dart';
import 'package:portfolio/core/animations/scroll_reveal.dart';
import 'package:portfolio/core/responsive/responsive.dart';
import 'package:portfolio/core/widgets/magnetic_button.dart';
import 'package:url_launcher/url_launcher.dart';

/// Cinematic final contact section and animated footer.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key, required this.onBackToTop});

  final VoidCallback onBackToTop;

  Future<void> _launch(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    final launched = await launchUrl(
      uri,
      mode: LaunchMode.platformDefault,
    );
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not open $url'),
          backgroundColor: AppColors.surfaceBright,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      color: AppColors.background,
      child: Stack(
        children: [
          const Positioned.fill(
            child: AnimatedGradientBackground(intensity: 0.75),
          ),
          Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: isMobile ? 90 : 140),
                child: SectionContainer(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ScrollReveal(
                        child: Text(
                          '06  /  CONTACT',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.electricBlueLight,
                                letterSpacing: 2.2,
                              ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      ScrollReveal(
                        delay: const Duration(milliseconds: 80),
                        child: ShaderMask(
                          blendMode: BlendMode.srcIn,
                          shaderCallback: (bounds) =>
                              AppColors.subtleTextGradient.createShader(bounds),
                          child: Text(
                            "HAVE AN IDEA?\nLET'S BUILD SOMETHING\nEXTRAORDINARY.",
                            style: Theme.of(context)
                                .textTheme
                                .displayLarge
                                ?.copyWith(
                                  fontSize: Responsive.fluid(
                                    context,
                                    min: 34,
                                    max: 72,
                                  ),
                                  height: 1.0,
                                  letterSpacing: isMobile ? -1.2 : -2.4,
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      ScrollReveal(
                        delay: const Duration(milliseconds: 140),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 560),
                          child: Text(
                            'Based in ${AppConstants.location}. Open to Senior Flutter engineering roles, architectural consulting, and ambitious digital products.',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      ScrollReveal(
                        delay: const Duration(milliseconds: 200),
                        child: Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            MagneticButton(
                              label: AppConstants.email,
                              icon: Icons.mail_outline_rounded,
                              onTap: () =>
                                  _launch(context, AppConstants.emailUrl),
                            ),
                            MagneticButton(
                              label: 'Download Resume',
                              isPrimary: false,
                              icon: Icons.download_rounded,
                              onTap: () =>
                                  _launch(context, AppConstants.resumeUrl),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 48),
                      ScrollReveal(
                        delay: const Duration(milliseconds: 260),
                        child: Wrap(
                          spacing: 14,
                          runSpacing: 14,
                          children: [
                            _SocialChip(
                              label: AppConstants.phone,
                              onTap: () =>
                                  _launch(context, AppConstants.phoneUrl),
                            ),
                            _SocialChip(
                              label: 'LinkedIn',
                              onTap: () =>
                                  _launch(context, AppConstants.linkedInUrl),
                            ),
                            _SocialChip(
                              label: 'GitHub',
                              onTap: () =>
                                  _launch(context, AppConstants.gitHubUrl),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Minimal animated footer
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: AppColors.borderSubtle),
                  ),
                ),
                padding: const EdgeInsets.symmetric(vertical: 28),
                child: SectionContainer(
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 16,
                    runSpacing: 14,
                    children: [
                      Text(
                        'PARAS LAXKAR  ·  BUILT 100% WITH FLUTTER WEB & DART',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 11,
                              letterSpacing: 1.5,
                            ),
                      ),
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: onBackToTop,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'BACK TO TOP',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: AppColors.textPrimary,
                                      fontSize: 11,
                                    ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.arrow_upward_rounded,
                                size: 15,
                                color: AppColors.electricBlueLight,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SocialChip extends StatefulWidget {
  const _SocialChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_SocialChip> createState() => _SocialChipState();
}

class _SocialChipState extends State<_SocialChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: _hovered
                ? Colors.white.withValues(alpha: 0.08)
                : Colors.white.withValues(alpha: 0.03),
            border: Border.all(
              color: _hovered
                  ? AppColors.electricBlueLight.withValues(alpha: 0.6)
                  : AppColors.borderSubtle,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: _hovered ? Colors.white : AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.north_east_rounded,
                size: 15,
                color: _hovered
                    ? AppColors.electricBlueLight
                    : AppColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
