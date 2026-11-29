import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/animations/scroll_reveal_block.dart';
import 'package:portfolio/core/constants/portfolio_data.dart';
import 'package:portfolio/core/painters/particle_universe.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';
import 'package:portfolio/core/widgets/magnetic_interaction.dart';
import 'package:url_launcher/url_launcher.dart';

/// Environment 06: THE NEXT CHAPTER — Dramatic closing space & film-frame footer.
class NextChapterSection extends StatelessWidget {
  const NextChapterSection({
    super.key,
    required this.onReplayIntro,
    required this.onBackToTop,
  });

  final VoidCallback onReplayIntro;
  final VoidCallback onBackToTop;

  Future<void> _openUrl(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    final ok = await launchUrl(uri, mode: LaunchMode.platformDefault);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Unable to open $url'),
          backgroundColor: ArchitectureColors.iridescentHighlight,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return Container(
      width: double.infinity,
      color: ArchitectureColors.obsidian,
      child: Stack(
        children: [
          const Positioned.fill(
            child: ParticleUniverse(particleDensity: 0.45, gridOpacity: 0.6),
          ),
          Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: isMobile ? 96 : 148),
                child: ArchitecturalContainer(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ScrollRevealBlock(
                        child: Text(
                          '06 // THE NEXT CHAPTER',
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: ArchitectureColors.electricBlueSoft,
                                    letterSpacing: 2.2,
                                  ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      ScrollRevealBlock(
                        delay: const Duration(milliseconds: 80),
                        child: Text(
                          'THE NEXT GREAT IDEA\nCOULD START HERE.',
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge
                              ?.copyWith(
                                fontSize: ResponsiveLayout.fluid(
                                  context,
                                  min: 34,
                                  max: 74,
                                ),
                                letterSpacing: isMobile ? -1.2 : -2.6,
                              ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      ScrollRevealBlock(
                        delay: const Duration(milliseconds: 140),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 560),
                          child: Text(
                            "Have an ambitious product in mind? Let's turn it into something real.",
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(
                                  fontSize: isMobile ? 16 : 19,
                                  color: ArchitectureColors.warmWhite
                                      .withValues(alpha: 0.85),
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 38),
                      ScrollRevealBlock(
                        delay: const Duration(milliseconds: 200),
                        child: Wrap(
                          spacing: 14,
                          runSpacing: 14,
                          children: [
                            ArchitecturalActionButton(
                              label: PortfolioData.email,
                              icon: Icons.mail_outline_rounded,
                              onTap: () =>
                                  _openUrl(context, PortfolioData.emailUrl),
                            ),
                            ArchitecturalActionButton(
                              label: 'DOWNLOAD RESUME',
                              isPrimary: false,
                              icon: Icons.download_rounded,
                              onTap: () =>
                                  _openUrl(context, PortfolioData.resumeUrl),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 44),
                      ScrollRevealBlock(
                        delay: const Duration(milliseconds: 240),
                        child: Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            _TerminalLink(
                              label: 'LINKEDIN',
                              onTap: () =>
                                  _openUrl(context, PortfolioData.linkedInUrl),
                            ),
                            _TerminalLink(
                              label: 'GITHUB',
                              onTap: () =>
                                  _openUrl(context, PortfolioData.gitHubUrl),
                            ),
                            _TerminalLink(
                              label: PortfolioData.phone,
                              onTap: () =>
                                  _openUrl(context, PortfolioData.phoneUrl),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Final film-frame footer
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: ArchitectureColors.hairline),
                  ),
                ),
                padding: const EdgeInsets.symmetric(vertical: 26),
                child: ArchitecturalContainer(
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 18,
                    runSpacing: 14,
                    children: [
                      Text(
                        '${PortfolioData.systemName}  //  PARAS LAXKAR  ·  ${PortfolioData.location.toUpperCase()}',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 10.5,
                              letterSpacing: 1.5,
                            ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextButton(
                            onPressed: onReplayIntro,
                            child: Text(
                              'REPLAY AWAKENING',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: ArchitectureColors.electricBlueSoft,
                                    fontSize: 10.5,
                                  ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          TextButton.icon(
                            onPressed: onBackToTop,
                            icon: const Icon(
                              Icons.arrow_upward_rounded,
                              size: 14,
                              color: ArchitectureColors.warmWhite,
                            ),
                            label: Text(
                              'TOP',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: ArchitectureColors.warmWhite,
                                    fontSize: 10.5,
                                  ),
                            ),
                          ),
                        ],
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

class _TerminalLink extends StatefulWidget {
  const _TerminalLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_TerminalLink> createState() => _TerminalLinkState();
}

class _TerminalLinkState extends State<_TerminalLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MagneticInteraction(
      onTap: widget.onTap,
      strength: 0.18,
      semanticLabel: widget.label,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          decoration: BoxDecoration(
            color: _hovered
                ? ArchitectureColors.iridescentHighlight
                : ArchitectureColors.iridescentSurface,
            border: Border.all(
              color: _hovered
                  ? ArchitectureColors.electricBlueSoft
                  : ArchitectureColors.hairline,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 11,
                      color: _hovered
                          ? ArchitectureColors.warmWhite
                          : ArchitectureColors.metallicSilver,
                    ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.north_east_rounded,
                size: 14,
                color: _hovered
                    ? ArchitectureColors.electricBlueSoft
                    : ArchitectureColors.mutedSteel,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
