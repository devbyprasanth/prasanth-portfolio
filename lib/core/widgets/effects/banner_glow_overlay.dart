import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'ai_effects_config.dart';

/// Renders a clean rounded banner frame (clipping image corners smoothly inside
/// the border) with a soft glow localized strictly along the top of the banner
/// that follows horizontal mouse movement.
class BannerGlowOverlay extends StatefulWidget {
  const BannerGlowOverlay({
    super.key,
    required this.borderRadius,
    required this.backgroundColor,
    required this.baseBorderColor,
    required this.glowColor,
    required this.child,
  });

  final double borderRadius;
  final Color backgroundColor;
  final Color baseBorderColor;
  final Color glowColor;
  final Widget child;

  @override
  State<BannerGlowOverlay> createState() => _BannerGlowOverlayState();
}

class _BannerGlowOverlayState extends State<BannerGlowOverlay> {
  final ValueNotifier<double?> _pointerX = ValueNotifier<double?>(null);
  bool _hovered = false;

  @override
  void dispose() {
    _pointerX.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(widget.borderRadius);

    return RepaintBoundary(
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onHover: (event) => _pointerX.value = event.localPosition.dx,
        onExit: (_) {
          _pointerX.value = null;
          setState(() => _hovered = false);
        },
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: radius,
            boxShadow: [
              BoxShadow(
                color: widget.glowColor.withValues(alpha: 0.14),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: radius,
                child: Stack(
                  children: [
                    widget.child,
                    if (AiEffectsConfig.enableBannerGlow)
                      Positioned.fill(
                        child: IgnorePointer(
                          child: TweenAnimationBuilder<double>(
                            tween: Tween<double>(end: _hovered ? 1.0 : 0.0),
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeOutCubic,
                            builder: (context, intensity, _) {
                              if (intensity <= 0.01) {
                                return const SizedBox.shrink();
                              }
                              return ValueListenableBuilder<double?>(
                                valueListenable: _pointerX,
                                builder: (_, pointerX, _) {
                                  return CustomPaint(
                                    painter: _TopBannerGlowPainter(
                                      pointerX: pointerX,
                                      intensity: intensity,
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Positioned.fill(
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: radius,
                      border: Border.all(
                        color: widget.baseBorderColor,
                        width: 1.0,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBannerGlowPainter extends CustomPainter {
  _TopBannerGlowPainter({
    required this.pointerX,
    required this.intensity,
  });

  final double? pointerX;
  final double intensity;

  @override
  void paint(Canvas canvas, Size size) {
    final focusX = (pointerX ?? size.width * 0.5).clamp(0.0, size.width);

    // Wide elliptical glow anchored at the top edge; fades smoothly to 0 alpha
    // well above the bottom of the banner with zero hard-cut seam.
    final verticalRadius = size.height * 0.64;
    const horizontalStretch = 2.1;
    final circleRect = Rect.fromCircle(
      center: Offset.zero,
      radius: verticalRadius,
    );

    canvas.save();
    canvas.translate(focusX, 0);
    canvas.scale(horizontalStretch, 1.0);

    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF7DD3FC).withValues(alpha: 0.24 * intensity),
          const Color(0xFF38BDF8).withValues(alpha: 0.10 * intensity),
          const Color(0xFF2563EB).withValues(alpha: 0.025 * intensity),
          Colors.transparent,
        ],
        stops: const [0.0, 0.38, 0.72, 1.0],
      ).createShader(circleRect);

    canvas.drawCircle(Offset.zero, verticalRadius, glowPaint);
    canvas.restore();

    // Soft glowing hairline along the top edge centered above the mouse.
    final halfWidth = math.min(180.0, size.width * 0.22);
    final topEdgeRect = Rect.fromLTWH(
      focusX - halfWidth,
      0,
      halfWidth * 2,
      2.0,
    );
    final edgePaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.transparent,
          const Color(0xFF38BDF8).withValues(alpha: 0.75 * intensity),
          const Color(0xFFE0F2FE).withValues(alpha: 0.9 * intensity),
          const Color(0xFF38BDF8).withValues(alpha: 0.75 * intensity),
          Colors.transparent,
        ],
      ).createShader(topEdgeRect);

    canvas.drawRect(topEdgeRect, edgePaint);
  }

  @override
  bool shouldRepaint(covariant _TopBannerGlowPainter oldDelegate) {
    return oldDelegate.pointerX != pointerX ||
        oldDelegate.intensity != intensity;
  }
}
