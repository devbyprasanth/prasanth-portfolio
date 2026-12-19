import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/portfolio_theme.dart';
import '../../../domain/entities/portfolio_entities.dart';
import '../cards/timeline_role_tile.dart';
import 'package:prasanth_portfolio/core/widgets/effects/hover_spotlight_card.dart';
import 'package:prasanth_portfolio/core/widgets/section_header.dart';

class ExperienceEducationSection extends StatelessWidget {
  const ExperienceEducationSection({
    super.key,
    required this.profile,
  });

  final PortfolioProfileEntity profile;

  @override
  Widget build(BuildContext context) {
    final muted = PortfolioTheme.mutedTextFor(context);
    final accent = PortfolioTheme.accentFor(context);
    final basePrimary = Theme.of(context).colorScheme.primary;

    final expCard = HoverSpotlightCard(
      borderRadius: 18,
      liftOffset: -2.5,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: basePrimary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.business_center_outlined, color: accent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.overallRole,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      Text(
                        '${profile.company} · ${profile.overallPeriod}',
                        style: TextStyle(
                          color: accent,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            for (var i = 0; i < profile.experienceRoles.length; i++) ...[
              TimelineRoleTile(
                title: profile.experienceRoles[i].title,
                period: profile.experienceRoles[i].period,
                detail: profile.experienceRoles[i].detail,
              ),
              if (i < profile.experienceRoles.length - 1)
                const SizedBox(height: 14),
            ],
            const SizedBox(height: 12),
            Text(
              'Location: ${profile.companyLocation}',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: muted),
            ),
          ],
        ),
      ),
    );

    final eduCard = HoverSpotlightCard(
      borderRadius: 18,
      liftOffset: -2.5,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Education',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 14),
            ...profile.education.map(
              (edu) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            edu.degree,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: basePrimary.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'Score: ${edu.score}',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${edu.institution}, ${edu.university} (${edu.period})',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: muted),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );

    final achievementsCard = HoverSpotlightCard(
      borderRadius: 18,
      liftOffset: -2.5,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Achievements',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.emoji_events_outlined, color: accent, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.achievementTitle,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        profile.achievementDescription,
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          eyebrow: 'Career & Credentials',
          title: 'Experience, Education & Achievements',
        ),
        const SizedBox(height: 24),
        expCard,
        const SizedBox(height: 18),
        eduCard,
        const SizedBox(height: 18),
        achievementsCard,
      ],
    );
  }
}
