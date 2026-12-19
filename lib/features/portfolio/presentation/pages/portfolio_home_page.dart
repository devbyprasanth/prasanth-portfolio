import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:prasanth_portfolio/core/widgets/scroll_to_top_progress_button.dart';
import 'package:prasanth_portfolio/features/contact/presentation/widgets/contact_section.dart';
import 'package:prasanth_portfolio/features/resume/presentation/widgets/resume_preview_modal.dart';
import '../../domain/entities/portfolio_entities.dart';
import '../bloc/portfolio/portfolio_bloc.dart';
import '../bloc/portfolio/portfolio_state.dart';
import '../widgets/header/nav_section_item.dart';
import '../widgets/header/portfolio_app_bar.dart';
import '../widgets/header/portfolio_mobile_drawer.dart';
import '../widgets/sections/experience_education_section.dart';
import '../widgets/sections/hero_section.dart';
import '../widgets/sections/portfolio_footer.dart';
import '../widgets/sections/projects_section.dart';
import '../widgets/sections/skills_section.dart';

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final _scrollController = ScrollController();
  final _scrollProgressNotifier = ValueNotifier<double>(0);
  final _showScrollToTopNotifier = ValueNotifier<bool>(false);

  final _aboutKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _contactKey = GlobalKey();

  late final List<NavSectionItem> _navSections = [
    NavSectionItem(
      label: 'About',
      sectionKey: _aboutKey,
      icon: Icons.person_outline_rounded,
    ),
    NavSectionItem(
      label: 'Projects',
      sectionKey: _projectsKey,
      icon: Icons.apps_rounded,
    ),
    NavSectionItem(
      label: 'Skills',
      sectionKey: _skillsKey,
      icon: Icons.code_rounded,
    ),
    NavSectionItem(
      label: 'Experience',
      sectionKey: _experienceKey,
      icon: Icons.work_history_outlined,
    ),
    NavSectionItem(
      label: 'Contact',
      sectionKey: _contactKey,
      icon: Icons.mail_outline_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  void _handleScroll() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    final max = pos.maxScrollExtent;
    final nextProgress = max > 0 ? (pos.pixels / max).clamp(0.0, 1.0) : 0.0;
    final nextTop = pos.pixels > 420;

    if ((nextProgress - _scrollProgressNotifier.value).abs() > 0.005) {
      _scrollProgressNotifier.value = nextProgress;
    }
    if (nextTop != _showScrollToTopNotifier.value) {
      _showScrollToTopNotifier.value = nextTop;
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    _scrollProgressNotifier.dispose();
    _showScrollToTopNotifier.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }

  void _scrollTo(GlobalKey key) {
    if (key == _aboutKey) {
      _scrollToTop();
      return;
    }
    final targetContext = key.currentContext;
    if (targetContext == null || !_scrollController.hasClients) return;
    final renderObject = targetContext.findRenderObject();
    if (renderObject == null) return;

    final viewport = RenderAbstractViewport.of(renderObject);
    final rawOffset = viewport.getOffsetToReveal(renderObject, 0.0).offset;
    final targetOffset = (rawOffset - 28.0).clamp(
      0.0,
      _scrollController.position.maxScrollExtent,
    );
    _scrollController.animateTo(
      targetOffset,
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeInOutCubic,
    );
  }

  Widget _buildCenteredSection({
    required Key sectionKey,
    required bool isDesktop,
    required Widget child,
    double? bottomSpacing,
  }) {
    final gap = bottomSpacing ?? (isDesktop ? 80 : 56);
    return SliverToBoxAdapter(
      child: RepaintBoundary(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1180),
            child: Padding(
              padding: EdgeInsets.only(
                left: isDesktop ? 24 : 16,
                right: isDesktop ? 24 : 16,
                bottom: gap,
              ),
              child: KeyedSubtree(
                key: sectionKey,
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 980;

    return BlocBuilder<PortfolioBloc, PortfolioState>(
      buildWhen: (prev, curr) => prev.profile != curr.profile,
      builder: (context, state) {
        final PortfolioProfileEntity? profile = state.profile;
        if (profile == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          endDrawer: isDesktop
              ? null
              : PortfolioMobileDrawer(
                  fullName: profile.fullName,
                  navSections: _navSections,
                  onNavigate: _scrollTo,
                  onOpenResume: () => showResumePreviewModal(context, profile),
                ),
          floatingActionButton: ScrollToTopProgressButton(
            visibleListenable: _showScrollToTopNotifier,
            progressListenable: _scrollProgressNotifier,
            onPressed: _scrollToTop,
          ),
          appBar: PortfolioAppBar(
            displayName: profile.displayName,
            isDesktop: isDesktop,
            navSections: _navSections,
            onBrandTap: () => _scrollTo(_aboutKey),
            onNavigate: _scrollTo,
          ),
          body: Scrollbar(
            controller: _scrollController,
            thumbVisibility: isDesktop,
            child: CustomScrollView(
              controller: _scrollController,
              scrollCacheExtent: const ScrollCacheExtent.pixels(6000),
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.only(top: isDesktop ? 36 : 22),
                ),
                _buildCenteredSection(
                  sectionKey: _aboutKey,
                  isDesktop: isDesktop,
                  child: HeroSection(
                    profile: profile,
                    width: width,
                    onProjectsTap: () => _scrollTo(_projectsKey),
                    onSkillsTap: () => _scrollTo(_skillsKey),
                  ),
                ),
                _buildCenteredSection(
                  sectionKey: _projectsKey,
                  isDesktop: isDesktop,
                  child: ProjectsSection(profile: profile, width: width),
                ),
                _buildCenteredSection(
                  sectionKey: _skillsKey,
                  isDesktop: isDesktop,
                  child: const SkillsSection(),
                ),
                _buildCenteredSection(
                  sectionKey: _experienceKey,
                  isDesktop: isDesktop,
                  child: ExperienceEducationSection(profile: profile),
                ),
                _buildCenteredSection(
                  sectionKey: _contactKey,
                  isDesktop: isDesktop,
                  bottomSpacing: isDesktop ? 56 : 40,
                  child: ContactSection(profile: profile, width: width),
                ),
                SliverToBoxAdapter(
                  child: RepaintBoundary(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1180),
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: isDesktop ? 24 : 16,
                            right: isDesktop ? 24 : 16,
                            bottom: isDesktop ? 40 : 28,
                          ),
                          child: PortfolioFooter(
                            displayName: profile.displayName,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
