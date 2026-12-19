import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'package:prasanth_portfolio/core/theme/app_colors.dart';

/// Floating Back-to-Top circular button surrounded by an animated gradient
/// outer progress ring tracking scroll progress cleanly via [ValueListenable]s.
class ScrollToTopProgressButton extends StatefulWidget {
  const ScrollToTopProgressButton({
    super.key,
    required this.visibleListenable,
    required this.progressListenable,
    required this.onPressed,
  });

  final ValueListenable<bool> visibleListenable;
  final ValueListenable<double> progressListenable;
  final VoidCallback onPressed;

  @override
  State<ScrollToTopProgressButton> createState() =>
      _ScrollToTopProgressButtonState();
}

class _ScrollToTopProgressButtonState extends State<ScrollToTopProgressButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return RepaintBoundary(
      child: ValueListenableBuilder<bool>(
        valueListenable: widget.visibleListenable,
        builder: (_, visible, _) {
          if (!visible) return const SizedBox.shrink();

          return Tooltip(
            message: 'Back to Top',
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (_) => setState(() => _hovered = true),
              onExit: (_) => setState(() => _hovered = false),
              child: GestureDetector(
                onTap: widget.onPressed,
                behavior: HitTestBehavior.opaque,
                child: AnimatedScale(
                  scale: _hovered ? 1.08 : 1.0,
                  duration: const Duration(milliseconds: 160),
                  curve: Curves.easeOutCubic,
                  child: SizedBox(
                    width: 52,
                    height: 52,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned.fill(
                          child: ValueListenableBuilder<double>(
                            valueListenable: widget.progressListenable,
                            builder: (_, progress, _) {
                              return CustomPaint(
                                painter: _CircularProgressBorderPainter(
                                  progress: progress,
                                  isDark: isDark,
                                  hovered: _hovered,
                                ),
                              );
                            },
                          ),
                        ),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: _hovered
                                  ? const [
                                      AppColors.cyanAccent,
                                      AppColors.primaryBlue,
                                    ]
                                  : const [
                                      AppColors.primaryBlue,
                                      AppColors.primaryBlueHover,
                                    ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryBlue.withValues(
                                  alpha: _hovered ? 0.45 : 0.28,
                                ),
                                blurRadius: _hovered ? 14 : 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.keyboard_arrow_up_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CircularProgressBorderPainter extends CustomPainter {
  _CircularProgressBorderPainter({
    required this.progress,
    required this.isDark,
    required this.hovered,
  });

  final double progress;
  final bool isDark;
  final bool hovered;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 3.0;
    final rect = (Offset.zero & size).deflate(strokeWidth / 2);

    // Subtle outer track ring
    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = isDark
          ? Colors.white.withValues(alpha: 0.14)
          : AppColors.lightChipBorder.withValues(alpha: 0.85);

    canvas.drawArc(rect, 0, 2 * math.pi, false, trackPaint);

    final clamped = progress.clamp(0.0, 1.0);
    if (clamped <= 0) return;

    // Gradient progress arc sweeping clockwise from top
    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: -math.pi / 2,
        endAngle: 1.5 * math.pi,
        colors: hovered
            ? const [
                AppColors.cyanAccent,
                Color(0xFF5EEAD4),
                AppColors.primaryBlue,
                AppColors.cyanAccent,
              ]
            : const [
                AppColors.primaryBlue,
                AppColors.cyanAccent,
                Color(0xFF5EEAD4),
                AppColors.primaryBlue,
              ],
      ).createShader(rect);

    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * clamped,
      false,
      arcPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CircularProgressBorderPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.isDark != isDark ||
        oldDelegate.hovered != hovered;
  }
}
