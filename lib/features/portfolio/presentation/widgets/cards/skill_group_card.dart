import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/portfolio_theme.dart';
import '../../../domain/entities/portfolio_entities.dart';
import '../../mappers/portfolio_icon_mapper.dart';
import 'package:prasanth_portfolio/core/widgets/effects/hover_spotlight_card.dart';

class SkillGroupCard extends StatelessWidget {
  const SkillGroupCard({
    super.key,
    required this.group,
    required this.query,
  });

  final SkillGroupEntity group;
  final String query;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lowerQuery = query.trim().toLowerCase();
    final accent = PortfolioTheme.accentFor(context);
    final basePrimary = Theme.of(context).colorScheme.primary;

    return HoverSpotlightCard(
      borderRadius: 18,
      liftOffset: -2.5,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  mapPortfolioIcon(group.iconKey),
                  size: 19,
                  color: accent,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    group.category,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 7,
              runSpacing: 7,
              children: group.skills.map((skill) {
                final matched = lowerQuery.isNotEmpty &&
                    skill.toLowerCase().contains(lowerQuery);
                return _InteractiveSkillChip(
                  label: skill,
                  matched: matched,
                  isDark: isDark,
                  accent: accent,
                  basePrimary: basePrimary,
                );
              }).toList(growable: false),
            ),
          ],
        ),
      ),
    );
  }
}

class _InteractiveSkillChip extends StatefulWidget {
  const _InteractiveSkillChip({
    required this.label,
    required this.matched,
    required this.isDark,
    required this.accent,
    required this.basePrimary,
  });

  final String label;
  final bool matched;
  final bool isDark;
  final Color accent;
  final Color basePrimary;

  @override
  State<_InteractiveSkillChip> createState() => _InteractiveSkillChipState();
}

class _InteractiveSkillChipState extends State<_InteractiveSkillChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.matched || _hovered;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: active
              ? widget.basePrimary.withValues(alpha: widget.matched ? 0.2 : 0.14)
              : (widget.isDark
                  ? AppColors.darkFieldFill
                  : AppColors.lightFieldFill),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: active
                ? widget.basePrimary
                : (widget.isDark
                    ? AppColors.darkChipBorder
                    : AppColors.lightChipBorder),
          ),
        ),
        child: Text(
          widget.label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: active ? FontWeight.w700 : FontWeight.w600,
            color: active
                ? widget.accent
                : (widget.isDark
                    ? AppColors.darkChipText
                    : AppColors.lightChipText),
          ),
        ),
      ),
    );
  }
}
