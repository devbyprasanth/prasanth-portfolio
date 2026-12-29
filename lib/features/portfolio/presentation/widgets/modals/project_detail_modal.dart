import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/portfolio_theme.dart';
import '../../../../../core/utils/external_link_launcher.dart';
import '../../../domain/entities/portfolio_entities.dart';
import '../../mappers/portfolio_icon_mapper.dart';
import 'package:prasanth_portfolio/core/widgets/tech_chip.dart';

void showProjectDetailModal(
  BuildContext context, {
  required ProjectEntity project,
  required String company,
}) {
  final width = MediaQuery.sizeOf(context).width;
  final isWide = width >= 720;

  Widget buildContent(ScrollController? scrollController) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final muted = PortfolioTheme.mutedTextFor(context);
    final accent = PortfolioTheme.accentFor(context);
    final basePrimary = Theme.of(context).colorScheme.primary;

    return SelectionArea(
      child: ListView(
        controller: scrollController,
        shrinkWrap: true,
        padding: const EdgeInsets.all(24),
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: basePrimary.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  mapPortfolioIcon(project.iconKey),
                  color: accent,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    Text(
                      project.subtitle,
                      style: TextStyle(
                        color: accent,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close_rounded),
                tooltip: 'Close',
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: basePrimary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '${project.badge} · $company',
              style: TextStyle(
                color: accent,
                fontWeight: FontWeight.w700,
                fontSize: 12.5,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            project.summary,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: muted,
                  height: 1.5,
                ),
          ),
          const SizedBox(height: 18),
          Text(
            'Key Engineering Contributions',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 10),
          ...project.highlights.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    size: 18,
                    color: accent,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      item,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            height: 1.45,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Technologies Used',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: project.techStack
                .map((t) => TechChip(label: t, isDark: isDark))
                .toList(growable: false),
          ),
          if (project.liveUrl != null || project.apkUrl != null) ...[
            const SizedBox(height: 18),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                if (project.liveUrl != null)
                  FilledButton.icon(
                    onPressed: () => ExternalLinkLauncher.launch(
                      context,
                      project.liveUrl!,
                      fallbackCopyText: project.liveUrl,
                    ),
                    icon: const Icon(Icons.open_in_new_rounded, size: 17),
                    label: const Text('Live Demo'),
                  ),
                if (project.apkUrl != null)
                  OutlinedButton.icon(
                    onPressed: () => ExternalLinkLauncher.launch(
                      context,
                      project.apkUrl!,
                      fallbackCopyText: project.apkUrl,
                    ),
                    icon: const Icon(Icons.android_rounded, size: 17),
                    label: const Text('Download APK'),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  if (isWide) {
    showDialog<void>(
      context: context,
      builder: (_) => Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680, maxHeight: 680),
          child: buildContent(null),
        ),
      ),
    );
  } else {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.8,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (_, controller) => buildContent(controller),
      ),
    );
  }
}
