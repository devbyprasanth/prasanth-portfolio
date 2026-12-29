import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'package:prasanth_portfolio/core/theme/app_colors.dart';
import 'package:prasanth_portfolio/core/theme/portfolio_theme.dart';

class BrandLogo extends StatefulWidget {
  const BrandLogo({
    super.key,
    required this.displayName,
    required this.onTap,
  });

  final String displayName;
  final VoidCallback onTap;

  @override
  State<BrandLogo> createState() => _BrandLogoState();
}

class _BrandLogoState extends State<BrandLogo>
    with SingleTickerProviderStateMixin {
  static const _subtitles = [
    'Flutter Developer',
    'Software Developer',
    'Mobile App Developer',
    'Android · iOS · Web',
    'AI Workflow Automation',
    'Open to Work',
  ];
  static const _onlineGreen = Color(0xFF10B981);

  bool _hovered = false;
  int _subtitleIndex = 0;
  Timer? _subtitleTimer;
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();

    _subtitleTimer = Timer.periodic(const Duration(milliseconds: 3200), (_) {
      if (!mounted) return;
      setState(() {
        _subtitleIndex = (_subtitleIndex + 1) % _subtitles.length;
      });
    });
  }

  @override
  void dispose() {
    _subtitleTimer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final basePrimary = Theme.of(context).colorScheme.primary;
    final accent = PortfolioTheme.accentFor(context);
    final activeSubtitle = _subtitles[_subtitleIndex];
    final isOpenToWork = _subtitleIndex == _subtitles.length - 1;

    return Tooltip(
      message: 'Open to Flutter Developer roles',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                RepaintBoundary(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      AnimatedScale(
                        scale: _hovered ? 1.06 : 1.0,
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutCubic,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          width: 38,
                          height: 38,
                          padding: const EdgeInsets.all(1.5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(11),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                basePrimary,
                                AppColors.cyanAccent,
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: (isDark
                                        ? AppColors.cyanAccent
                                        : basePrimary)
                                    .withValues(alpha: _hovered ? 0.38 : 0.16),
                                blurRadius: _hovered ? 14 : 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF0B1628)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(9.5),
                            ),
                            child: Center(
                              child: ShaderMask(
                                shaderCallback: (bounds) => LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: isDark
                                      ? const [
                                          Color(0xFF60A5FA),
                                          Color(0xFF5EEAD4),
                                        ]
                                      : [
                                          basePrimary,
                                          const Color(0xFF0284C7),
                                        ],
                                ).createShader(bounds),
                                child: const Text(
                                  'PK',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 13.5,
                                    letterSpacing: 0.6,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: -2.5,
                        bottom: -2.5,
                        child: _PulsingStatusDot(
                          animation: _pulseController,
                          color: _onlineGreen,
                          ringColor: isDark
                              ? AppColors.darkNavBg
                              : AppColors.lightNavBg,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 11),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        widget.displayName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.2,
                            ),
                      ),
                      const SizedBox(height: 1),
                      ClipRect(
                        child: SizedBox(
                          height: 16,
                          width: 170,
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 520),
                            switchInCurve: Curves.easeOutCubic,
                            switchOutCurve: Curves.easeInCubic,
                            layoutBuilder: (currentChild, previousChildren) {
                              return Stack(
                                alignment: Alignment.centerLeft,
                                children: [
                                  ...previousChildren,
                                  if (currentChild != null) currentChild,
                                ],
                              );
                            },
                            transitionBuilder: (child, animation) {
                              final isIncoming =
                                  child.key == ValueKey(activeSubtitle);
                              final slide = Tween<Offset>(
                                begin: isIncoming
                                    ? const Offset(0, 0.35)
                                    : const Offset(0, -0.35),
                                end: Offset.zero,
                              ).animate(animation);
                              return FadeTransition(
                                opacity: animation,
                                child: SlideTransition(
                                  position: slide,
                                  child: child,
                                ),
                              );
                            },
                            child: Text(
                              activeSubtitle,
                              key: ValueKey(activeSubtitle),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: isOpenToWork ? _onlineGreen : accent,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.15,
                                    height: 1.15,
                                  ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PulsingStatusDot extends StatelessWidget {
  const _PulsingStatusDot({
    required this.animation,
    required this.color,
    required this.ringColor,
  });

  final Animation<double> animation;
  final Color color;
  final Color ringColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 12,
      height: 12,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: animation,
            builder: (context, _) {
              final t = animation.value;
              return Transform.scale(
                scale: 0.9 + (t * 0.85),
                child: Opacity(
                  opacity: (1.0 - t).clamp(0.0, 1.0) * 0.6,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                    child: const SizedBox(width: 9, height: 9),
                  ),
                ),
              );
            },
          ),
          Container(
            width: 9.5,
            height: 9.5,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(color: ringColor, width: 1.7),
            ),
          ),
        ],
      ),
    );
  }
}
