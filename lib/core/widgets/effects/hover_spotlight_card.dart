import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:prasanth_portfolio/core/theme/app_colors.dart';
import 'ai_effects_config.dart';

/// Interactive card wrapper that adds a cursor-tracking radial spotlight glow,
/// crisp accent border highlight, and subtle elevation lift on mouse hover.
/// Theme colors update instantaneously while hover lift/glow animates smoothly.
class HoverSpotlightCard extends StatefulWidget {
  const HoverSpotlightCard({
    super.key,
    required this.child,
    this.borderRadius = 18,
    this.liftOffset = -3.0,
    this.enableLift = true,
    this.backgroundColor,
    this.borderColor,
    this.hoverBorderColor,
  });

  final Widget child;
  final double borderRadius;
  final double liftOffset;
  final bool enableLift;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? hoverBorderColor;

  @override
  State<HoverSpotlightCard> createState() => _HoverSpotlightCardState();
}

class _HoverSpotlightCardState extends State<HoverSpotlightCard> {
  final ValueNotifier<Offset?> _pointerLocal = ValueNotifier<Offset?>(null);
  bool _hovered = false;

  @override
  void dispose() {
    _pointerLocal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!AiEffectsConfig.enableHoverSpotlights) {
      return widget.child;
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final basePrimary = Theme.of(context).colorScheme.primary;
    final bg = widget.backgroundColor ??
        (isDark ? AppColors.darkCardBg : AppColors.lightCardBg);
    final restBorder = widget.borderColor ??
        (isDark ? AppColors.darkBorder : AppColors.lightBorder);
    final activeBorder =
        widget.hoverBorderColor ?? basePrimary.withValues(alpha: 0.78);

    return RepaintBoundary(
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onHover: (event) => _pointerLocal.value = event.localPosition,
        onExit: (_) {
          _pointerLocal.value = null;
          setState(() => _hovered = false);
        },
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(end: _hovered ? 1.0 : 0.0),
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          builder: (context, hoverT, child) {
            final dy = widget.enableLift ? widget.liftOffset * hoverT : 0.0;
            return Transform.translate(
              offset: Offset(0, dy),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(widget.borderRadius),
                  boxShadow: hoverT > 0.01
                      ? [
                          BoxShadow(
                            color: basePrimary.withValues(
                              alpha: (isDark ? 0.22 : 0.14) * hoverT,
                            ),
                            blurRadius: 20 * hoverT,
                            offset: Offset(0, 8 * hoverT),
                          ),
                        ]
                      : const [],
                ),
                child: child,
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(
                color: _hovered ? activeBorder : restBorder,
                width: _hovered ? 1.4 : 1,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: [
                widget.child,
                Positioned.fill(
                  child: IgnorePointer(
                    child: ValueListenableBuilder<Offset?>(
                      valueListenable: _pointerLocal,
                      builder: (_, pointer, _) {
                        if (pointer == null) return const SizedBox.shrink();
                        return CustomPaint(
                          painter: _CursorSpotlightPainter(
                            pointer: pointer,
                            isDark: isDark,
                            accent: basePrimary,
                          ),
                        );
                      },
                    ),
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

class _CursorSpotlightPainter extends CustomPainter {
  _CursorSpotlightPainter({
    required this.pointer,
    required this.isDark,
    required this.accent,
  });

  final Offset pointer;
  final bool isDark;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final radius = math.max(size.width, size.height) * 0.42;
    final glowColor = isDark ? AppColors.cyanAccent : accent;
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          glowColor.withValues(alpha: isDark ? 0.14 : 0.08),
          accent.withValues(alpha: isDark ? 0.04 : 0.02),
          Colors.transparent,
        ],
        stops: const [0.0, 0.45, 1.0],
      ).createShader(Rect.fromCircle(center: pointer, radius: radius));

    canvas.drawRect(Offset.zero & size, paint);
  }

  @override
  bool shouldRepaint(covariant _CursorSpotlightPainter oldDelegate) {
    return oldDelegate.pointer != pointer ||
        oldDelegate.isDark != isDark ||
        oldDelegate.accent != accent;
  }
}
