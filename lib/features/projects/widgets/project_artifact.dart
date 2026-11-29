import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/constants/portfolio_data.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';
import 'package:portfolio/core/widgets/magnetic_interaction.dart';
import 'package:portfolio/features/projects/painters/artifact_device_painter.dart';

/// Digital product exhibition artifact with interactive case-study modal.
class ProjectArtifact extends StatefulWidget {
  const ProjectArtifact({
    super.key,
    required this.artifact,
    required this.artifactIndex,
    this.isCompact = false,
  });

  final ProjectArtifactData artifact;
  final int artifactIndex;
  final bool isCompact;

  @override
  State<ProjectArtifact> createState() => _ProjectArtifactState();
}

class _ProjectArtifactState extends State<ProjectArtifact> {
  bool _hovered = false;

  void _openCaseStudy(int initialIndex) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.88),
      builder: (_) => _CaseStudyModal(initialIndex: initialIndex),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context) || widget.isCompact;
    final p = widget.artifact;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        padding: EdgeInsets.all(isMobile ? 22 : 34),
        decoration: BoxDecoration(
          color: ArchitectureColors.iridescentSurface,
          border: Border.all(
            color: _hovered
                ? p.accentColor.withValues(alpha: 0.65)
                : ArchitectureColors.hairline,
          ),
        ),
        child: isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 230,
                    width: double.infinity,
                    child: GestureDetector(
                      onTap: () => _openCaseStudy(widget.artifactIndex),
                      child: ArtifactDeviceVisual(
                        artifact: p,
                        isHovered: _hovered,
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  _ArtifactInfoColumn(
                    artifact: p,
                    onOpenCaseStudy: () => _openCaseStudy(widget.artifactIndex),
                  ),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 5,
                    child: SingleChildScrollView(
                      physics: const NeverScrollableScrollPhysics(),
                      child: _ArtifactInfoColumn(
                        artifact: p,
                        onOpenCaseStudy: () =>
                            _openCaseStudy(widget.artifactIndex),
                      ),
                    ),
                  ),
                  const SizedBox(width: 36),
                  Expanded(
                    flex: 6,
                    child: SizedBox(
                      height: 360,
                      child: MouseRegion(
                        cursor: SystemMouseCursors.zoomIn,
                        child: GestureDetector(
                          onTap: () => _openCaseStudy(widget.artifactIndex),
                          child: ArtifactDeviceVisual(
                            artifact: p,
                            isHovered: _hovered,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _ArtifactInfoColumn extends StatelessWidget {
  const _ArtifactInfoColumn({
    required this.artifact,
    required this.onOpenCaseStudy,
  });

  final ProjectArtifactData artifact;
  final VoidCallback onOpenCaseStudy;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '${artifact.index}  //  ${artifact.subtitle.toUpperCase()}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: ArchitectureColors.electricBlueSoft,
                fontSize: 10.5,
                letterSpacing: 1.8,
              ),
        ),
        const SizedBox(height: 14),
        Text(
          artifact.title,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontSize: ResponsiveLayout.fluid(context, min: 28, max: 42),
              ),
        ),
        const SizedBox(height: 14),
        Text(
          artifact.description,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 15.5),
        ),
        const SizedBox(height: 18),
        Text(
          'CONTRIBUTION',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 10),
        ),
        const SizedBox(height: 6),
        Text(
          artifact.contribution,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: ArchitectureColors.warmWhite,
                fontSize: 14,
              ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: artifact.technologies.map((tech) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: ArchitectureColors.obsidian,
                border: Border.all(color: ArchitectureColors.hairline),
              ),
              child: Text(
                tech,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 10.5,
                      letterSpacing: 0.6,
                      color: ArchitectureColors.metallicSilver,
                    ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 22),
        ArchitecturalActionButton(
          label: 'OPEN CASE STUDY',
          isPrimary: false,
          icon: Icons.north_east_rounded,
          onTap: onOpenCaseStudy,
        ),
      ],
    );
  }
}

class _CaseStudyModal extends StatefulWidget {
  const _CaseStudyModal({required this.initialIndex});

  final int initialIndex;

  @override
  State<_CaseStudyModal> createState() => _CaseStudyModalState();
}

class _CaseStudyModalState extends State<_CaseStudyModal> {
  late int _index;

  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final projects = PortfolioData.projects;
    final p = projects[_index];
    final isMobile = ResponsiveLayout.isMobile(context);

    return Dialog(
      backgroundColor: ArchitectureColors.obsidianElevated,
      insetPadding: EdgeInsets.all(isMobile ? 14 : 32),
      shape: const RoundedRectangleBorder(
        side: BorderSide(color: ArchitectureColors.hairlineBright),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960, maxHeight: 680),
        child: Padding(
          padding: EdgeInsets.all(isMobile ? 20 : 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      '${p.code}  //  ${p.title}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: ArchitectureColors.electricBlueSoft,
                            fontSize: 13,
                          ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close case study',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(
                      Icons.close_rounded,
                      color: ArchitectureColors.warmWhite,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: isMobile ? 220 : 280,
                        width: double.infinity,
                        child: InteractiveViewer(
                          minScale: 0.85,
                          maxScale: 2.8,
                          child: ArtifactDeviceVisual(
                            artifact: p,
                            isHovered: true,
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      Text(
                        p.subtitle,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        p.description,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'ENGINEERING HIGHLIGHTS',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: ArchitectureColors.electricBlueSoft,
                            ),
                      ),
                      const SizedBox(height: 10),
                      ...p.caseStudyHighlights.map((item) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 8),
                                child: SizedBox(
                                  width: 5,
                                  height: 5,
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      color: ArchitectureColors.electricBlue,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  item,
                                  style: Theme.of(context).textTheme.bodyMedium,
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
              const SizedBox(height: 16),
              const Divider(color: ArchitectureColors.hairline),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: _index > 0
                        ? () => setState(() => _index--)
                        : null,
                    icon: const Icon(Icons.arrow_back_rounded, size: 16),
                    label: const Text('PREVIOUS'),
                  ),
                  Text(
                    '0${_index + 1} / 0${projects.length}',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  TextButton.icon(
                    onPressed: _index < projects.length - 1
                        ? () => setState(() => _index++)
                        : null,
                    icon: const Icon(Icons.arrow_forward_rounded, size: 16),
                    label: const Text('NEXT'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
