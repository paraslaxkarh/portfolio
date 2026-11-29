import 'package:flutter/material.dart';
import 'package:portfolio/app/theme/digital_architecture_theme.dart';
import 'package:portfolio/core/animations/scroll_reveal_block.dart';
import 'package:portfolio/core/constants/portfolio_data.dart';
import 'package:portfolio/core/responsive/responsive_layout.dart';

/// Environment 05: HOW I THINK — Experimental typographic statements.
class HowIThinkSection extends StatelessWidget {
  const HowIThinkSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return Container(
      width: double.infinity,
      color: ArchitectureColors.obsidianElevated,
      padding: EdgeInsets.symmetric(vertical: isMobile ? 80 : 128),
      child: ArchitecturalContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ScrollRevealBlock(
              child: Text(
                '05 // HOW I THINK',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: ArchitectureColors.electricBlueSoft,
                      letterSpacing: 2.2,
                    ),
              ),
            ),
            SizedBox(height: isMobile ? 32 : 52),
            ...List.generate(PortfolioData.philosophyStatements.length, (i) {
              final stmt = PortfolioData.philosophyStatements[i];
              return ScrollRevealBlock(
                delay: Duration(milliseconds: 70 * i),
                child: _StatementRow(statement: stmt),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _StatementRow extends StatefulWidget {
  const _StatementRow({required this.statement});

  final PhilosophyStatement statement;

  @override
  State<_StatementRow> createState() => _StatementRowState();
}

class _StatementRowState extends State<_StatementRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: EdgeInsets.symmetric(vertical: isMobile ? 24 : 34),
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: _hovered
                  ? ArchitectureColors.electricBlueSoft.withValues(alpha: 0.6)
                  : ArchitectureColors.hairline,
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: isMobile ? 42 : 76,
              child: Text(
                widget.statement.index,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: _hovered
                          ? ArchitectureColors.electricBlueSoft
                          : ArchitectureColors.mutedSteel,
                      fontSize: 13,
                    ),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 220),
                    style: Theme.of(context).textTheme.displaySmall!.copyWith(
                          fontSize:
                              ResponsiveLayout.fluid(context, min: 24, max: 44),
                          color: _hovered
                              ? ArchitectureColors.warmWhite
                              : ArchitectureColors.warmWhite
                                  .withValues(alpha: 0.9),
                        ),
                    child: Text(widget.statement.headline),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.statement.subtext,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: ArchitectureColors.metallicSilver,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
