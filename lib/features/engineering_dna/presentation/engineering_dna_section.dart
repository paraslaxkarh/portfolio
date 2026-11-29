import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/animations/scroll_reveal_block.dart';
import 'package:portfolio/core/constants/portfolio_data.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';
import 'package:portfolio/features/engineering_dna/widgets/interactive_node_network.dart';

/// Environment 02: THE ENGINEERING DNA — Interactive technology network.
class EngineeringDnaSection extends StatefulWidget {
  const EngineeringDnaSection({super.key});

  @override
  State<EngineeringDnaSection> createState() => _EngineeringDnaSectionState();
}

class _EngineeringDnaSectionState extends State<EngineeringDnaSection> {
  String? _selectedCategoryId;

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    final activeCat = _selectedCategoryId == null
        ? null
        : PortfolioData.dnaCategories
            .firstWhere((c) => c.id == _selectedCategoryId);

    return Container(
      width: double.infinity,
      color: ArchitectureColors.obsidian,
      padding: EdgeInsets.symmetric(vertical: isMobile ? 80 : 128),
      child: ArchitecturalContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ScrollRevealBlock(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '02 // THE ENGINEERING DNA',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: ArchitectureColors.electricBlueSoft,
                          letterSpacing: 2.2,
                        ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'A Living Technology\nArchitecture.',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontSize:
                              ResponsiveLayout.fluid(context, min: 32, max: 56),
                        ),
                  ),
                  const SizedBox(height: 14),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 620),
                    child: Text(
                      activeCat?.summary ??
                          'Select a domain or inspect any node in the graph to trace how architecture, state, APIs, and hardware integrations interconnect.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: isMobile ? 28 : 40),
            ScrollRevealBlock(
              delay: const Duration(milliseconds: 90),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _DomainTab(
                    code: 'ALL',
                    label: 'FULL NETWORK',
                    selected: _selectedCategoryId == null,
                    onTap: () => setState(() => _selectedCategoryId = null),
                  ),
                  ...PortfolioData.dnaCategories.map((cat) {
                    return _DomainTab(
                      code: cat.code,
                      label: cat.title,
                      selected: _selectedCategoryId == cat.id,
                      onTap: () => setState(() {
                        _selectedCategoryId =
                            _selectedCategoryId == cat.id ? null : cat.id;
                      }),
                    );
                  }),
                ],
              ),
            ),
            SizedBox(height: isMobile ? 24 : 32),
            ScrollRevealBlock(
              delay: const Duration(milliseconds: 140),
              child: InteractiveNodeNetwork(
                selectedCategoryId: _selectedCategoryId,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DomainTab extends StatelessWidget {
  const _DomainTab({
    required this.code,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String code;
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
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: selected
                ? ArchitectureColors.electricBlue
                : ArchitectureColors.iridescentSurface,
            border: Border.all(
              color: selected
                  ? ArchitectureColors.electricBlueSoft
                  : ArchitectureColors.hairline,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                code,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontSize: 10,
                      color: selected
                          ? ArchitectureColors.warmWhite
                          : ArchitectureColors.electricBlueSoft,
                    ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 11,
                        letterSpacing: 1.2,
                        color: selected
                            ? ArchitectureColors.warmWhite
                            : ArchitectureColors.metallicSilver,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
