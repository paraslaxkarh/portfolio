import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/constants/portfolio_data.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';

/// Interactive living network of engineering nodes and connections.
class InteractiveNodeNetwork extends StatefulWidget {
  const InteractiveNodeNetwork({
    super.key,
    required this.selectedCategoryId,
  });

  final String? selectedCategoryId;

  @override
  State<InteractiveNodeNetwork> createState() => _InteractiveNodeNetworkState();
}

class _InteractiveNodeNetworkState extends State<InteractiveNodeNetwork> {
  String _selectedNodeId = 'flutter';
  String? _hoveredNodeId;
  Offset _pointer = Offset.zero;

  DnaNode get _activeNode {
    final targetId = _hoveredNodeId ?? _selectedNodeId;
    return PortfolioData.dnaNodes.firstWhere(
      (n) => n.id == targetId,
      orElse: () => PortfolioData.dnaNodes.first,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final active = _activeNode;
    final relatedIds = <String>{active.id, ...active.connections};

    if (isMobile) {
      return _MobileNetworkLayout(
        nodes: PortfolioData.dnaNodes,
        activeNode: active,
        relatedIds: relatedIds,
        selectedCategoryId: widget.selectedCategoryId,
        onSelectNode: (id) => setState(() => _selectedNodeId = id),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MouseRegion(
          onHover: (e) {
            final box = context.findRenderObject() as RenderBox?;
            if (box == null || !box.hasSize) return;
            setState(() {
              _pointer = Offset(
                ((e.localPosition.dx / box.size.width) - 0.5) * 2,
                ((e.localPosition.dy / box.size.height) - 0.5) * 2,
              );
            });
          },
          onExit: (_) => setState(() {
            _pointer = Offset.zero;
            _hoveredNodeId = null;
          }),
          child: Container(
            height: 460,
            width: double.infinity,
            decoration: BoxDecoration(
              color: ArchitectureColors.obsidianElevated,
              border: Border.all(color: ArchitectureColors.hairline),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final size = Size(constraints.maxWidth, constraints.maxHeight);
                return Stack(
                  children: [
                    Positioned.fill(
                      child: RepaintBoundary(
                        child: CustomPaint(
                          painter: _NetworkGraphPainter(
                            nodes: PortfolioData.dnaNodes,
                            activeNode: active,
                            relatedIds: relatedIds,
                            selectedCategoryId: widget.selectedCategoryId,
                            pointer: _pointer,
                          ),
                        ),
                      ),
                    ),
                    ...PortfolioData.dnaNodes.map((node) {
                      final inCategory = widget.selectedCategoryId == null ||
                          node.categoryId == widget.selectedCategoryId;
                      final isSelected = node.id == active.id;
                      final isRelated = relatedIds.contains(node.id);
                      final dx = node.position.dx * size.width +
                          _pointer.dx * (isSelected ? 8 : 4);
                      final dy = node.position.dy * size.height +
                          _pointer.dy * (isSelected ? 8 : 4);

                      return Positioned(
                        left: (dx - 64).clamp(8.0, size.width - 136),
                        top: (dy - 16).clamp(8.0, size.height - 40),
                        child: MouseRegion(
                          cursor: SystemMouseCursors.click,
                          onEnter: (_) =>
                              setState(() => _hoveredNodeId = node.id),
                          onExit: (_) => setState(() => _hoveredNodeId = null),
                          child: GestureDetector(
                            onTap: () =>
                                setState(() => _selectedNodeId = node.id),
                            child: AnimatedOpacity(
                              duration: const Duration(milliseconds: 220),
                              opacity: !inCategory
                                  ? 0.22
                                  : (isRelated ? 1.0 : 0.62),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? ArchitectureColors.electricBlue
                                      : (isRelated
                                          ? ArchitectureColors
                                              .iridescentHighlight
                                          : ArchitectureColors
                                              .iridescentSurface),
                                  border: Border.all(
                                    color: isSelected
                                        ? ArchitectureColors.warmWhite
                                        : (isRelated
                                            ? ArchitectureColors.electricBlueSoft
                                            : ArchitectureColors.hairline),
                                  ),
                                ),
                                child: Text(
                                  node.label,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(
                                        fontSize: 10.5,
                                        letterSpacing: 0.8,
                                        color: isSelected
                                            ? ArchitectureColors.warmWhite
                                            : ArchitectureColors.metallicSilver,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 20),
        _NodeInspectorBar(activeNode: active),
      ],
    );
  }
}

class _MobileNetworkLayout extends StatelessWidget {
  const _MobileNetworkLayout({
    required this.nodes,
    required this.activeNode,
    required this.relatedIds,
    required this.selectedCategoryId,
    required this.onSelectNode,
  });

  final List<DnaNode> nodes;
  final DnaNode activeNode;
  final Set<String> relatedIds;
  final String? selectedCategoryId;
  final ValueChanged<String> onSelectNode;

  @override
  Widget build(BuildContext context) {
    final filtered = selectedCategoryId == null
        ? nodes
        : nodes.where((n) => n.categoryId == selectedCategoryId).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 210,
          width: double.infinity,
          decoration: BoxDecoration(
            color: ArchitectureColors.obsidianElevated,
            border: Border.all(color: ArchitectureColors.hairline),
          ),
          child: RepaintBoundary(
            child: CustomPaint(
              painter: _NetworkGraphPainter(
                nodes: nodes,
                activeNode: activeNode,
                relatedIds: relatedIds,
                selectedCategoryId: selectedCategoryId,
                pointer: Offset.zero,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: filtered.map((node) {
            final isSelected = node.id == activeNode.id;
            final isRelated = relatedIds.contains(node.id);
            return GestureDetector(
              onTap: () => onSelectNode(node.id),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? ArchitectureColors.electricBlue
                      : (isRelated
                          ? ArchitectureColors.iridescentHighlight
                          : ArchitectureColors.iridescentSurface),
                  border: Border.all(
                    color: isSelected
                        ? ArchitectureColors.warmWhite
                        : (isRelated
                            ? ArchitectureColors.electricBlueSoft
                            : ArchitectureColors.hairline),
                  ),
                ),
                child: Text(
                  node.label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 10.5,
                        letterSpacing: 0.8,
                        color: isSelected
                            ? ArchitectureColors.warmWhite
                            : ArchitectureColors.metallicSilver,
                      ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        _NodeInspectorBar(activeNode: activeNode),
      ],
    );
  }
}

class _NodeInspectorBar extends StatelessWidget {
  const _NodeInspectorBar({required this.activeNode});

  final DnaNode activeNode;

  @override
  Widget build(BuildContext context) {
    final connectedLabels = PortfolioData.dnaNodes
        .where((n) => activeNode.connections.contains(n.id))
        .map((n) => n.label)
        .join('  ·  ');

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      child: Container(
        key: ValueKey(activeNode.id),
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: ArchitectureColors.iridescentSurface,
          border: Border.all(color: ArchitectureColors.hairline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  activeNode.label.toUpperCase(),
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: ArchitectureColors.electricBlueSoft,
                        fontSize: 13,
                      ),
                ),
                Text(
                  '// LINKED TO: $connectedLabels',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 10.5,
                        color: ArchitectureColors.mutedSteel,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              activeNode.description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: ArchitectureColors.warmWhite,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NetworkGraphPainter extends CustomPainter {
  _NetworkGraphPainter({
    required this.nodes,
    required this.activeNode,
    required this.relatedIds,
    required this.selectedCategoryId,
    required this.pointer,
  });

  final List<DnaNode> nodes;
  final DnaNode activeNode;
  final Set<String> relatedIds;
  final String? selectedCategoryId;
  final Offset pointer;

  @override
  void paint(Canvas canvas, Size size) {
    final map = {for (final n in nodes) n.id: n};

    Offset posOf(DnaNode n) => Offset(
          n.position.dx * size.width + pointer.dx * (n.id == activeNode.id ? 8 : 4),
          n.position.dy * size.height +
              pointer.dy * (n.id == activeNode.id ? 8 : 4),
        );

    final baseLine = Paint()
      ..color = ArchitectureColors.hairline
      ..strokeWidth = 0.8;

    final activeLine = Paint()
      ..color = ArchitectureColors.electricBlueSoft.withValues(alpha: 0.78)
      ..strokeWidth = 1.6;

    for (final node in nodes) {
      final p1 = posOf(node);
      for (final targetId in node.connections) {
        final target = map[targetId];
        if (target == null) continue;
        final p2 = posOf(target);
        final isHighlighted = (node.id == activeNode.id ||
            target.id == activeNode.id);
        canvas.drawLine(p1, p2, isHighlighted ? activeLine : baseLine);
      }
    }

    for (final node in nodes) {
      final p = posOf(node);
      final isSelected = node.id == activeNode.id;
      final isRelated = relatedIds.contains(node.id);
      final inCategory =
          selectedCategoryId == null || node.categoryId == selectedCategoryId;

      final dotPaint = Paint()
        ..color = isSelected
            ? ArchitectureColors.electricBlue
            : (isRelated
                ? ArchitectureColors.electricBlueSoft
                : ArchitectureColors.mutedSteel.withValues(
                    alpha: inCategory ? 0.8 : 0.25,
                  ));
      canvas.drawCircle(p, isSelected ? 5.5 : 3.2, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _NetworkGraphPainter oldDelegate) {
    return oldDelegate.activeNode.id != activeNode.id ||
        oldDelegate.selectedCategoryId != selectedCategoryId ||
        oldDelegate.pointer != pointer;
  }
}
