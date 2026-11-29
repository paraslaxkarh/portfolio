import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/app_theme.dart';
import 'package:portfolio/core/responsive/responsive.dart';
import 'package:portfolio/features/projects/models/project_model.dart';
import 'package:portfolio/features/projects/widgets/project_mockup_visual.dart';

/// Full-width premium project showcase card with hover interaction and
/// interactive inspection modal.
class ProjectShowcase extends StatefulWidget {
  const ProjectShowcase({
    super.key,
    required this.project,
    this.isCompact = false,
    this.scrollProgress = 0.0,
  });

  final ProjectModel project;
  final bool isCompact;
  final double scrollProgress;

  @override
  State<ProjectShowcase> createState() => _ProjectShowcaseState();
}

class _ProjectShowcaseState extends State<ProjectShowcase> {
  bool _hovered = false;

  void _openInteractivePreview() {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.85),
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: AppColors.surface,
          insetPadding: const EdgeInsets.all(24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: const BorderSide(color: AppColors.borderMedium),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820, maxHeight: 620),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${widget.project.index}  ·  ${widget.project.title}',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      IconButton(
                        tooltip: 'Close preview',
                        onPressed: () => Navigator.of(dialogContext).pop(),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Pinch or scroll to zoom interactive mockup',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: InteractiveViewer(
                        minScale: 0.8,
                        maxScale: 3.0,
                        child: ProjectMockupVisual(
                          project: widget.project,
                          isHovered: true,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context) || widget.isCompact;
    final p = widget.project;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.all(isMobile ? 22 : 36),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          color: AppColors.backgroundElevated,
          border: Border.all(
            color: _hovered
                ? p.accentColor.withValues(alpha: 0.45)
                : AppColors.borderSubtle,
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: p.accentColor.withValues(alpha: 0.14),
                    blurRadius: 48,
                    spreadRadius: -12,
                  ),
                ]
              : null,
        ),
        child: isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 240,
                    width: double.infinity,
                    child: GestureDetector(
                      onTap: _openInteractivePreview,
                      child: ProjectMockupVisual(
                        project: p,
                        isHovered: _hovered,
                        scrollProgress: widget.scrollProgress,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _ProjectDetails(
                    project: p,
                    onInspect: _openInteractivePreview,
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
                      child: _ProjectDetails(
                        project: p,
                        onInspect: _openInteractivePreview,
                      ),
                    ),
                  ),
                  const SizedBox(width: 40),
                  Expanded(
                    flex: 6,
                    child: SizedBox(
                      height: 380,
                      child: MouseRegion(
                        cursor: SystemMouseCursors.zoomIn,
                        child: GestureDetector(
                          onTap: _openInteractivePreview,
                          child: ProjectMockupVisual(
                            project: p,
                            isHovered: _hovered,
                            scrollProgress: widget.scrollProgress,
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

class _ProjectDetails extends StatelessWidget {
  const _ProjectDetails({
    required this.project,
    required this.onInspect,
  });

  final ProjectModel project;
  final VoidCallback onInspect;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Flexible(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: project.accentColor.withValues(alpha: 0.14),
                  border: Border.all(
                    color: project.accentColor.withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  '${project.index}  ·  ${project.category.toUpperCase()}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 10.5,
                        letterSpacing: 1.5,
                      ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Text(
          project.title,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                fontSize: Responsive.fluid(context, min: 28, max: 42),
                letterSpacing: -1.0,
              ),
        ),
        const SizedBox(height: 14),
        Text(
          project.description,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
        ),
        const SizedBox(height: 20),
        Text(
          'ROLE',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontSize: 10,
                letterSpacing: 2.0,
              ),
        ),
        const SizedBox(height: 6),
        Text(
          project.role,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: project.techStack.map((tech) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: Colors.white.withValues(alpha: 0.04),
                border: Border.all(color: AppColors.borderSubtle),
              ),
              child: Text(
                tech,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 22),
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: onInspect,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    'Inspect Visual Mockup',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.electricBlueLight,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(
                  Icons.zoom_in_rounded,
                  size: 16,
                  color: AppColors.electricBlueLight,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
