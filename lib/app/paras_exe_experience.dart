import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:portfolio/core/widgets/custom_cursor.dart';
import 'package:portfolio/core/widgets/responsive_navigation.dart';
import 'package:portfolio/core/widgets/scroll_progress_indicator.dart';
import 'package:portfolio/core/widgets/transition_overlay.dart';
import 'package:portfolio/features/about/presentation/enter_my_mind_section.dart';
import 'package:portfolio/features/awakening/presentation/awakening_hero_section.dart';
import 'package:portfolio/features/awakening/widgets/awakening_intro_overlay.dart';
import 'package:portfolio/features/contact/presentation/next_chapter_section.dart';
import 'package:portfolio/features/engineering_dna/presentation/engineering_dna_section.dart';
import 'package:portfolio/features/experience/presentation/evolution_section.dart';
import 'package:portfolio/features/philosophy/presentation/how_i_think_section.dart';
import 'package:portfolio/features/projects/presentation/cinematic_project_section.dart';

class ParasExeExperience extends StatefulWidget {
  const ParasExeExperience({super.key});

  @override
  State<ParasExeExperience> createState() => _ParasExeExperienceState();
}

class _ParasExeExperienceState extends State<ParasExeExperience> {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _sectionKeys = List.generate(7, (_) => GlobalKey());

  int _activeSection = 0;
  bool _isScrolled = false;
  bool _introDone = false;
  bool _transitioning = false;
  int _introEpoch = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.positions.isEmpty) return;
    final scrolled = _scrollController.positions.last.pixels > 36;

    int nextSection = 0;
    for (int i = 0; i < _sectionKeys.length; i++) {
      final ctx = _sectionKeys[i].currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;
      if (box.localToGlobal(Offset.zero).dy <= 220) {
        nextSection = i;
      }
    }

    if (scrolled != _isScrolled || nextSection != _activeSection) {
      setState(() {
        _isScrolled = scrolled;
        _activeSection = nextSection;
      });
    }
  }

  Future<void> _jumpToSection(int index) async {
    setState(() => _transitioning = true);
    if (index == 0) {
      await _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
    } else {
      final ctx = _sectionKeys[index].currentContext;
      if (ctx != null) {
        await Scrollable.ensureVisible(
          ctx,
          duration: const Duration(milliseconds: 850),
          curve: Curves.easeInOutCubic,
          alignment: 0.0,
        );
      }
    }
    if (mounted) {
      setState(() => _transitioning = false);
    }
  }

  void _replayIntro() {
    _scrollController.jumpTo(0);
    setState(() {
      _introEpoch++;
      _introDone = false;
    });
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.digit1) {
      _jumpToSection(0);
      return KeyEventResult.handled;
    } else if (key == LogicalKeyboardKey.digit2) {
      _jumpToSection(1);
      return KeyEventResult.handled;
    } else if (key == LogicalKeyboardKey.digit3) {
      _jumpToSection(2);
      return KeyEventResult.handled;
    } else if (key == LogicalKeyboardKey.digit4) {
      _jumpToSection(3);
      return KeyEventResult.handled;
    } else if (key == LogicalKeyboardKey.digit5) {
      _jumpToSection(4);
      return KeyEventResult.handled;
    } else if (key == LogicalKeyboardKey.digit6) {
      _jumpToSection(5);
      return KeyEventResult.handled;
    } else if (key == LogicalKeyboardKey.digit7) {
      _jumpToSection(6);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      autofocus: true,
      onKeyEvent: _handleKeyEvent,
      child: Scaffold(
        body: CustomCursor(
          child: Stack(
            children: [
              Scrollbar(
                controller: _scrollController,
                child: CustomScrollView(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  slivers: [
                    SliverToBoxAdapter(
                      child: KeyedSubtree(
                        key: _sectionKeys[0],
                        child: AwakeningHeroSection(
                          startReveal: _introDone,
                          onEnterProjects: () => _jumpToSection(3),
                          onEnterContact: () => _jumpToSection(6),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: SizedBox(key: _sectionKeys[1], height: 0),
                    ),
                    const EnterMyMindSliver(),
                    SliverToBoxAdapter(
                      child: KeyedSubtree(
                        key: _sectionKeys[2],
                        child: const EngineeringDnaSection(),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: SizedBox(key: _sectionKeys[3], height: 0),
                    ),
                    const CinematicProjectSectionSliver(),
                    SliverToBoxAdapter(
                      child: KeyedSubtree(
                        key: _sectionKeys[4],
                        child: const EvolutionSection(),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: KeyedSubtree(
                        key: _sectionKeys[5],
                        child: const HowIThinkSection(),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: KeyedSubtree(
                        key: _sectionKeys[6],
                        child: NextChapterSection(
                          onReplayIntro: _replayIntro,
                          onBackToTop: () => _jumpToSection(0),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Minimal architectural top navigation
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: ResponsiveNavigation(
                  activeSectionIndex: _activeSection,
                  isScrolled: _isScrolled,
                  onSelectSection: _jumpToSection,
                ),
              ),

              // Desktop telemetry scroll indicator
              Positioned(
                right: 24,
                bottom: 28,
                child: ScrollProgressIndicator(
                  scrollController: _scrollController,
                  activeSectionIndex: _activeSection,
                  onSelectSection: _jumpToSection,
                ),
              ),

              // Section-jump architectural transition overlay
              Positioned.fill(
                child: TransitionOverlay(visible: _transitioning),
              ),

              // Opening sequence: THE DIGITAL AWAKENING
              if (!_introDone)
                Positioned.fill(
                  child: AwakeningIntroOverlay(
                    key: ValueKey(_introEpoch),
                    onComplete: () {
                      if (mounted) {
                        setState(() => _introDone = true);
                      }
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
