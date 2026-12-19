import 'package:material_ui/material_ui.dart';

import '../../../../../core/constants/app_assets.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../domain/entities/portfolio_entities.dart';
import '../../mappers/portfolio_icon_mapper.dart';
import 'package:prasanth_portfolio/core/widgets/effects/banner_glow_overlay.dart';

/// Responsive hero banner combining the clean PNG studio backdrop with
/// dynamic, crisp Flutter typography, pillar cards, and highlight badges.
class HeroBanner extends StatelessWidget {
  const HeroBanner({
    super.key,
    required this.profile,
    required this.width,
  });

  final PortfolioProfileEntity profile;
  final double width;

  @override
  Widget build(BuildContext context) {
    final isDesktop = width >= 940;
    final isTablet = width >= 620 && width < 940;
    final basePrimary = Theme.of(context).colorScheme.primary;

    return BannerGlowOverlay(
      borderRadius: 20,
      backgroundColor: AppColors.bannerFallbackBg,
      baseBorderColor: basePrimary.withValues(alpha: 0.5),
      glowColor: basePrimary,
      child: Stack(
        children: [
            Positioned.fill(
              child: Image.asset(
                AppAssets.heroBannerBg,
                fit: BoxFit.cover,
                alignment:
                    isDesktop ? Alignment.centerRight : const Alignment(0.85, 0),
                filterQuality: FilterQuality.medium,
                cacheWidth: 1344,
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: isDesktop
                        ? const [
                            Color(0xEB061121),
                            Color(0xD6071426),
                            Color(0x99071426),
                            Color(0x1F071426),
                          ]
                        : const [
                            Color(0xF0061121),
                            Color(0xD9071426),
                            Color(0xB3071426),
                          ],
                    stops: isDesktop
                        ? const [0.0, 0.44, 0.68, 1.0]
                        : const [0.0, 0.6, 1.0],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isDesktop ? 28 : 18,
                vertical: isDesktop ? 24 : 18,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: isDesktop ? 0.64 : 1.0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.fullName,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isDesktop ? 26 : (isTablet ? 22 : 18),
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.6,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 2),
                        RichText(
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: isDesktop ? 36 : (isTablet ? 30 : 23),
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.4,
                              height: 1.08,
                            ),
                            children: [
                              TextSpan(
                                text: '${profile.bannerTitlePrefix} ',
                                style: const TextStyle(color: Colors.white),
                              ),
                              TextSpan(
                                text: profile.bannerTitleAccent,
                                style: const TextStyle(
                                  color: Color(0xFF5EEAD4),
                                  shadows: [
                                    Shadow(
                                      color: Color(0x9938BDF8),
                                      blurRadius: 16,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          profile.bannerSubtitle,
                          style: TextStyle(
                            color: const Color(0xFFA5B4FC),
                            fontSize: isDesktop ? 13.5 : 11.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: isDesktop ? 320 : 220,
                          height: 1.5,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF38BDF8),
                                Color(0x3338BDF8),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          profile.bannerTagline,
                          style: TextStyle(
                            color: const Color(0xFFE2E8F0),
                            fontSize: isDesktop ? 13.5 : 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: isDesktop ? 18 : 14),
                  _PillarCardsLayout(
                    pillars: profile.bannerPillars,
                    isDesktop: isDesktop,
                  ),
                  const SizedBox(height: 14),
                  Align(
                    alignment:
                        isDesktop ? Alignment.centerRight : Alignment.centerLeft,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: profile.bannerMetrics
                          .map((m) => _BannerMetricPill(metric: m))
                          .toList(growable: false),
                    ),
                  ),
                ],
              ),
            ),
          ],
      ),
    );
  }
}

class _PillarCardsLayout extends StatelessWidget {
  const _PillarCardsLayout({
    required this.pillars,
    required this.isDesktop,
  });

  final List<BannerPillarEntity> pillars;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    if (isDesktop) {
      return FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: 0.65,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < pillars.length; i++) ...[
                Expanded(child: _BannerPillarCard(pillar: pillars[i])),
                if (i < pillars.length - 1) const SizedBox(width: 10),
              ],
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        for (var i = 0; i < pillars.length; i += 2) ...[
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _BannerPillarCard(pillar: pillars[i])),
                const SizedBox(width: 8),
                Expanded(
                  child: i + 1 < pillars.length
                      ? _BannerPillarCard(pillar: pillars[i + 1])
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
          if (i + 2 < pillars.length) const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _BannerPillarCard extends StatelessWidget {
  const _BannerPillarCard({required this.pillar});

  final BannerPillarEntity pillar;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xB80B1628),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(
          color: const Color(0xFF38BDF8).withValues(alpha: 0.28),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            mapPortfolioIcon(pillar.iconKey),
            size: 20,
            color: const Color(0xFF38BDF8),
          ),
          const SizedBox(height: 6),
          Text(
            pillar.title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.3,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            pillar.subtitle,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFFCBD5E1),
              fontSize: 9.8,
              fontWeight: FontWeight.w500,
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerMetricPill extends StatelessWidget {
  const _BannerMetricPill({required this.metric});

  final BannerMetricEntity metric;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xCC0B1628),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFF38BDF8).withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            mapPortfolioIcon(metric.iconKey),
            size: 14,
            color: const Color(0xFF38BDF8),
          ),
          const SizedBox(width: 6),
          Text(
            metric.label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }
}
