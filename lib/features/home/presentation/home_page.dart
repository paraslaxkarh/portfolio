import 'package:flutter/material.dart';
import 'package:portfolio/core/widgets/animated_navigation.dart';
import 'package:portfolio/core/widgets/custom_cursor.dart';
import 'package:portfolio/core/widgets/page_loader.dart';
import 'package:portfolio/features/home/presentation/sections/about_section.dart';
import 'package:portfolio/features/home/presentation/sections/contact_section.dart';
import 'package:portfolio/features/home/presentation/sections/experience_section.dart';
import 'package:portfolio/features/home/presentation/sections/expertise_section.dart';
import 'package:portfolio/features/home/presentation/sections/hero_section.dart';
import 'package:portfolio/features/home/presentation/sections/mindset_section.dart';
import 'package:portfolio/features/home/presentation/sections/projects_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();

  final List<GlobalKey> _sectionKeys = List.generate(7, (_) => GlobalKey());

  static const List<NavItem> _navItems = [
    NavItem(label: 'About', sectionIndex: 1),
    NavItem(label: 'Expertise', sectionIndex: 2),
    NavItem(label: 'Projects', sectionIndex: 3),
    NavItem(label: 'Experience', sectionIndex: 4),
    NavItem(label: 'Contact', sectionIndex: 6),
  ];

  int _activeIndex = 0;
  bool _isScrolled = false;
  bool _loaderDone = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _handleScroll() {
    if (!_scrollController.hasClients) return;
    final offset = _scrollController.offset;
    final scrolled = offset > 40;

    int nextActive = 0;
    for (int i = 0; i < _sectionKeys.length; i++) {
      final ctx = _sectionKeys[i].currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;
      final dy = box.localToGlobal(Offset.zero).dy;
      if (dy <= 220) {
        nextActive = i;
      }
    }

    if (scrolled != _isScrolled || nextActive != _activeIndex) {
      setState(() {
        _isScrolled = scrolled;
        _activeIndex = nextActive;
      });
    }
  }

  Future<void> _scrollToSection(int index) async {
    if (index == 0) {
      await _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 850),
        curve: Curves.easeInOutCubic,
      );
      return;
    }

    final ctx = _sectionKeys[index].currentContext;
    if (ctx == null) return;
    await Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeInOutCubic,
      alignment: 0.0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                      child: HeroSection(
                        startReveal: _loaderDone,
                        onExploreProjects: () => _scrollToSection(3),
                        onContactTap: () => _scrollToSection(6),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(key: _sectionKeys[1], height: 0),
                  ),
                  const AboutSectionSliver(),
                  SliverToBoxAdapter(
                    child: KeyedSubtree(
                      key: _sectionKeys[2],
                      child: const ExpertiseSection(),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(key: _sectionKeys[3], height: 0),
                  ),
                  const ProjectsSectionSliver(),
                  SliverToBoxAdapter(
                    child: KeyedSubtree(
                      key: _sectionKeys[4],
                      child: const ExperienceSection(),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: KeyedSubtree(
                      key: _sectionKeys[5],
                      child: const MindsetSection(),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: KeyedSubtree(
                      key: _sectionKeys[6],
                      child: ContactSection(
                        onBackToTop: () => _scrollToSection(0),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Floating glassmorphic navigation bar
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: AnimatedNavigation(
                items: _navItems,
                activeIndex: _activeIndex,
                isScrolled: _isScrolled,
                onSelect: _scrollToSection,
              ),
            ),

            // Initial cinematic page loader
            if (!_loaderDone)
              Positioned.fill(
                child: PageLoader(
                  onFinished: () {
                    if (mounted) {
                      setState(() => _loaderDone = true);
                    }
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
