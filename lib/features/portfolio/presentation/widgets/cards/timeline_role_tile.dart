import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/portfolio_theme.dart';

class TimelineRoleTile extends StatefulWidget {
  const TimelineRoleTile({
    super.key,
    required this.title,
    required this.period,
    required this.detail,
  });

  final String title;
  final String period;
  final String detail;

  @override
  State<TimelineRoleTile> createState() => _TimelineRoleTileState();
}

class _TimelineRoleTileState extends State<TimelineRoleTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final muted = PortfolioTheme.mutedTextFor(context);
    final accent = PortfolioTheme.accentFor(context);
    final basePrimary = Theme.of(context).colorScheme.primary;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkScaffoldBg : AppColors.lightScaffoldBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _hovered
                ? basePrimary.withValues(alpha: 0.7)
                : Theme.of(context).dividerColor,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 4,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  Text(
                    widget.period,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: accent,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Text(
              widget.detail,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: muted,
                    height: 1.45,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
