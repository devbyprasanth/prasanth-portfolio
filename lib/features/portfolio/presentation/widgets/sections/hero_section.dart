import 'package:material_ui/material_ui.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/portfolio_theme.dart';
import '../../../../../core/utils/external_link_launcher.dart';
import 'package:prasanth_portfolio/core/widgets/effects/hover_spotlight_card.dart';
import 'package:prasanth_portfolio/core/widgets/linkedin_icon.dart';
import 'package:prasanth_portfolio/core/widgets/theme_action_button.dart';
import 'package:prasanth_portfolio/features/resume/presentation/widgets/resume_preview_modal.dart';
import 'package:prasanth_portfolio/features/portfolio/domain/entities/portfolio_entities.dart';
import '../cards/snapshot_row.dart';
import '../modals/profile_photo_preview_modal.dart';
import 'hero_banner.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.profile,
    required this.width,
    required this.onProjectsTap,
    required this.onSkillsTap,
  });

  final PortfolioProfileEntity profile;
  final double width;
  final VoidCallback onProjectsTap;
  final VoidCallback onSkillsTap;

  @override
  Widget build(BuildContext context) {
    final isWide = width >= 900;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final muted = PortfolioTheme.mutedTextFor(context);
    final basePrimary = Theme.of(context).colorScheme.primary;
    final accent = PortfolioTheme.accentFor(context);

    final leftIntro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _SquareProfilePhoto(
              size: isWide ? 84 : 78,
              onTap: () => showProfilePhotoPreviewModal(context, profile),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile.fullName,
                    style: (isWide
                            ? Theme.of(context).textTheme.headlineMedium
                            : Theme.of(context).textTheme.headlineSmall)
                        ?.copyWith(
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '3+ Years Experience · Android, iOS & Web',
                    style: TextStyle(
                      fontSize: isWide ? 13 : 12,
                      fontWeight: FontWeight.w700,
                      color: accent,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          profile.headline,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: accent,
              ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Icon(Icons.location_on_outlined, size: 16, color: muted),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                profile.location,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: muted,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SelectionArea(
          child: Text(
            profile.summary,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: muted,
                  height: 1.58,
                ),
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            ThemeActionButton(
              label: 'Resume PDF',
              icon: Icons.picture_as_pdf_rounded,
              filled: true,
              onPressed: () => showResumePreviewModal(context, profile),
            ),
            ThemeActionButton(
              label: 'Email Me',
              icon: Icons.email_rounded,
              filled: false,
              onPressed: () => ExternalLinkLauncher.launch(
                context,
                'mailto:${profile.email}',
                fallbackCopyText: profile.email,
              ),
            ),
            ThemeActionButton(
              label: profile.phone,
              icon: Icons.call_rounded,
              filled: false,
              onPressed: () => ExternalLinkLauncher.launch(
                context,
                'tel:${profile.phoneDial}',
                fallbackCopyText: profile.phone,
              ),
            ),
            ThemeActionButton(
              label: 'LinkedIn',
              leadingIcon: const LinkedInIcon(size: 18),
              filled: false,
              onPressed: () => ExternalLinkLauncher.launch(
                context,
                profile.linkedinUrl,
                fallbackCopyText: profile.linkedinUrl,
              ),
            ),
            ThemeActionButton(
              label: 'GitHub',
              icon: Icons.code_rounded,
              filled: false,
              onPressed: () => ExternalLinkLauncher.launch(
                context,
                profile.githubUrl,
                fallbackCopyText: profile.githubUrl,
              ),
            ),
          ],
        ),
      ],
    );

    final rightSnapshotCard = HoverSpotlightCard(
      borderRadius: 20,
      liftOffset: -3.0,
      backgroundColor: isDark ? AppColors.darkCardBg : AppColors.lightCardBg,
      borderColor: basePrimary.withValues(alpha: 0.45),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.verified_rounded, color: accent, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Core Engineering Strengths',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const SnapshotRow(
              icon: Icons.storefront_rounded,
              title: 'E-Commerce & UX (~50% Size Cut)',
              subtitle:
                  'Traditional & Bargain models, Razorpay/Cashfree, +30% retention, 65 MB → 32 MB & 99.5% crash-free',
            ),
            const SizedBox(height: 12),
            const SnapshotRow(
              icon: Icons.groups_rounded,
              title: 'Multi-App & Real-Time (30+ Modules)',
              subtitle:
                  '4-app School ecosystem with WebView 3D/games, Socket.IO, WebSockets, XMPP & push notifications',
            ),
            const SizedBox(height: 12),
            const SnapshotRow(
              icon: Icons.shield_outlined,
              title: 'Architecture, Maps & FreeRASP Security',
              subtitle:
                  'Clean Architecture, BLoC, Riverpod, Dio Cache, Google Maps & 5 FreeRASP threat checks',
            ),
            const SizedBox(height: 12),
            const SnapshotRow(
              icon: Icons.auto_awesome_outlined,
              title: 'CI/CD, Store Releases & AI R&D',
              subtitle:
                  'Play Console, App Store Connect, Docker, Cloudflare + internal n8n, RAG, LangChain, Qdrant (15+ PDFs)',
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ActionChip(
                  avatar: Icon(Icons.apps_rounded, size: 16, color: accent),
                  label: Text(
                    'Projects (${profile.projects.length + profile.personalProjects.length})',
                  ),
                  onPressed: onProjectsTap,
                ),
                ActionChip(
                  avatar: Icon(Icons.code_rounded, size: 16, color: accent),
                  label: const Text('Technical Skills'),
                  onPressed: onSkillsTap,
                ),
              ],
            ),
          ],
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HeroBanner(profile: profile, width: width),
        const SizedBox(height: 32),
        if (isWide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 6, child: leftIntro),
              const SizedBox(width: 30),
              Expanded(flex: 4, child: rightSnapshotCard),
            ],
          )
        else ...[
          leftIntro,
          const SizedBox(height: 26),
          rightSnapshotCard,
        ],
      ],
    );
  }
}

class _SquareProfilePhoto extends StatelessWidget {
  const _SquareProfilePhoto({
    required this.size,
    required this.onTap,
  });

  final double size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final basePrimary = Theme.of(context).colorScheme.primary;
    final accent = PortfolioTheme.accentFor(context);

    return Tooltip(
      message: 'Preview Profile Photo',
      child: Semantics(
        button: true,
        label: 'Preview Profile Photo',
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.all(3.5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [basePrimary, accent],
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  AppAssets.profilePhoto,
                  width: size,
                  height: size,
                  fit: BoxFit.cover,
                  cacheWidth: (size * 2.5).round(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
