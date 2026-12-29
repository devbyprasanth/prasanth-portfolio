import 'package:material_ui/material_ui.dart';

import '../../../domain/entities/portfolio_entities.dart';
import '../cards/project_card.dart';
import 'package:prasanth_portfolio/core/widgets/responsive_card_grid.dart';
import 'package:prasanth_portfolio/core/widgets/section_header.dart';
import '../modals/project_detail_modal.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({
    super.key,
    required this.profile,
    required this.width,
  });

  final PortfolioProfileEntity profile;
  final double width;

  @override
  Widget build(BuildContext context) {
    final cols = width >= 1020
        ? 3
        : width >= 640
            ? 2
            : 1;
    final personalCols = width >= 640 ? 2 : 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          eyebrow: 'Portfolio',
          title: 'Projects',
          subtitle:
              'Tap any project card to inspect details, architecture, and technologies used.',
        ),
        const SizedBox(height: 24),
        ResponsiveCardGrid(
          columns: cols,
          children: profile.projects
              .map(
                (project) => ProjectCard(
                  project: project,
                  onTap: () => showProjectDetailModal(
                    context,
                    project: project,
                    company: profile.company,
                  ),
                ),
              )
              .toList(growable: false),
        ),
        if (profile.personalProjects.isNotEmpty) ...[
          const SizedBox(height: 44),
          const SectionHeader(
            eyebrow: 'Side Builds',
            title: 'Personal Projects',
            subtitle:
                'Cross-platform apps deployed with automated CI/CD to Cloudflare Pages and GitHub Releases.',
          ),
          const SizedBox(height: 20),
          ResponsiveCardGrid(
            columns: personalCols,
            children: profile.personalProjects
                .map(
                  (project) => ProjectCard(
                    project: project,
                    onTap: () => showProjectDetailModal(
                      context,
                      project: project,
                      company: 'Personal Project',
                    ),
                  ),
                )
                .toList(growable: false),
          ),
        ],
      ],
    );
  }
}
