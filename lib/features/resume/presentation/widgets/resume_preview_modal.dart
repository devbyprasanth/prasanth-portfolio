import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'package:prasanth_portfolio/core/constants/app_assets.dart';
import 'package:prasanth_portfolio/core/theme/portfolio_theme.dart';
import 'package:prasanth_portfolio/core/utils/external_link_launcher.dart';
import 'package:prasanth_portfolio/core/widgets/effects/firework_overlay.dart';
import 'package:prasanth_portfolio/features/portfolio/domain/entities/portfolio_entities.dart';

import 'resume_pdf_pane.dart';

void showResumePreviewModal(
  BuildContext context,
  PortfolioProfileEntity profile,
) {
  final size = MediaQuery.sizeOf(context);
  final isCompact = size.width < 680;

  showDialog<void>(
    context: context,
    builder: (dialogContext) {
      final accent = PortfolioTheme.accentFor(dialogContext);
      return Dialog(
        insetPadding: EdgeInsets.symmetric(
          horizontal: isCompact ? 10 : 24,
          vertical: isCompact ? 12 : 20,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 940,
            maxHeight: size.height * 0.9,
          ),
          child: Padding(
            padding: EdgeInsets.all(isCompact ? 12 : 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(1.5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: accent, width: 1.5),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              AppAssets.profilePhoto,
                              width: 38,
                              height: 38,
                              fit: BoxFit.cover,
                              cacheWidth: 114,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'PRASANTH K.pdf',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15.5,
                              ),
                            ),
                            Text(
                              'ATS-Optimized Resume Preview',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: accent,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Builder(
                          builder: (btnCtx) => FilledButton.icon(
                            onPressed: () {
                              FireworkOverlay.show(
                                dialogContext,
                                origin: FireworkOverlay.centerOf(btnCtx),
                              );
                              if (supportsDirectWebPdfEmbed) {
                                triggerDirectPdfDownload();
                                ScaffoldMessenger.of(dialogContext)
                                    .showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Downloading PRASANTH K.pdf...',
                                        ),
                                      ),
                                    );
                              } else {
                                ExternalLinkLauncher.launch(
                                  dialogContext,
                                  profile.linkedinUrl,
                                  fallbackCopyText: profile.email,
                                );
                              }
                            },
                            icon: const Icon(Icons.download_rounded, size: 18),
                            label: const Text('Download PDF'),
                          ),
                        ),
                        if (kIsWeb)
                          OutlinedButton.icon(
                            onPressed: () => ExternalLinkLauncher.launch(
                              dialogContext,
                              AppAssets.webResumePdf,
                              fallbackCopyText: profile.email,
                            ),
                            icon: const Icon(
                              Icons.open_in_new_rounded,
                              size: 17,
                            ),
                            label: const Text('Open Tab'),
                          ),
                        IconButton(
                          onPressed: () => Navigator.of(dialogContext).pop(),
                          icon: const Icon(Icons.close_rounded),
                          tooltip: 'Close Resume',
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Expanded(child: ResumePdfPane(profile: profile)),
              ],
            ),
          ),
        ),
      );
    },
  );
}
