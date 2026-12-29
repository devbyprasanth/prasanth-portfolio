import 'package:material_ui/material_ui.dart';

import 'package:prasanth_portfolio/core/theme/portfolio_theme.dart';
import 'package:prasanth_portfolio/features/portfolio/domain/entities/portfolio_entities.dart';

void triggerDirectPdfDownload() {}

bool get supportsDirectWebPdfEmbed => false;

class ResumePdfPane extends StatelessWidget {
  const ResumePdfPane({
    super.key,
    required this.profile,
  });

  final PortfolioProfileEntity profile;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final muted = PortfolioTheme.mutedTextFor(context);
    final accent = PortfolioTheme.accentFor(context);

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF0F172A) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: SelectionArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              profile.fullName,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              profile.headline,
              style: TextStyle(
                color: accent,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Email: ${profile.email} | Mobile: ${profile.phone}\nLocation: ${profile.location} | LinkedIn: ${profile.linkedinDisplay}\nGitHub: ${profile.githubDisplay} | Portfolio: ${profile.websiteDisplay}',
              style: TextStyle(fontSize: 12.5, color: muted, height: 1.45),
            ),
            const Divider(height: 24),
            _PdfSectionTitle('PROFESSIONAL SUMMARY', accent),
            Text(
              profile.summary,
              style: const TextStyle(fontSize: 13, height: 1.5),
            ),
            const SizedBox(height: 16),
            _PdfSectionTitle('SKILLS', accent),
            ...profile.skillGroups.map(
              (g) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '${g.category}: ${g.skills.join(', ')}',
                  style: const TextStyle(fontSize: 12.5, height: 1.4),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _PdfSectionTitle('EXPERIENCE', accent),
            Text(
              '${profile.overallRole} — ${profile.company} (${profile.overallPeriod})',
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
            ),
            const SizedBox(height: 8),
            ...profile.projects.map(
              (p) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 3),
                    ...p.highlights.map(
                      (b) => Padding(
                        padding: const EdgeInsets.only(left: 10, bottom: 2),
                        child: Text(
                          '• $b',
                          style: const TextStyle(fontSize: 12.5, height: 1.4),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            if (profile.personalProjects.isNotEmpty) ...[
              _PdfSectionTitle('PERSONAL PROJECTS', accent),
              ...profile.personalProjects.map(
                (p) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 3),
                      ...p.highlights.map(
                        (b) => Padding(
                          padding: const EdgeInsets.only(left: 10, bottom: 2),
                          child: Text(
                            '• $b',
                            style: const TextStyle(fontSize: 12.5, height: 1.4),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
            _PdfSectionTitle('EDUCATION', accent),
            ...profile.education.map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  '${e.degree} (${e.period}) — ${e.institution}, ${e.university} · Score: ${e.score}',
                  style: const TextStyle(fontSize: 12.5),
                ),
              ),
            ),
            const SizedBox(height: 10),
            _PdfSectionTitle('ACHIEVEMENTS', accent),
            Text(
              '• ${profile.achievementTitle} — ${profile.achievementDescription}',
              style: const TextStyle(fontSize: 12.5),
            ),
          ],
        ),
      ),
    );
  }
}

class _PdfSectionTitle extends StatelessWidget {
  const _PdfSectionTitle(this.title, this.accent);

  final String title;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w800,
          color: accent,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
