import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'ai_effects_config.dart';

/// Wraps AI R&D cards with a subtle animated gradient border sweep.
class AiGlowFrame extends StatefulWidget {
  const AiGlowFrame({
    super.key,
    required this.enabled,
    required this.borderRadius,
    required this.child,
  });

  final bool enabled;
  final double borderRadius;
  final Widget child;

  @override
  State<AiGlowFrame> createState() => _AiGlowFrameState();
}

class _AiGlowFrameState extends State<AiGlowFrame>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final shouldAnimate = widget.enabled &&
        AiEffectsConfig.enableAiCardGlow &&
        !MediaQuery.disableAnimationsOf(context);
    if (shouldAnimate && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!shouldAnimate && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled || !AiEffectsConfig.enableAiCardGlow) {
      return widget.child;
    }

    return Stack(
      children: [
        widget.child,
        Positioned.fill(
          child: IgnorePointer(
            child: RepaintBoundary(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  return CustomPaint(
                    painter: _AiBorderSweepPainter(
                      progress: _controller.value,
                      borderRadius: widget.borderRadius,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AiBorderSweepPainter extends CustomPainter {
  _AiBorderSweepPainter({
    required this.progress,
    required this.borderRadius,
  });

  final double progress;
  final double borderRadius;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(
      rect.deflate(0.75),
      Radius.circular(borderRadius),
    );
    final angle = progress * 2 * math.pi;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..shader = SweepGradient(
        center: Alignment.center,
        transform: GradientRotation(angle),
        colors: [
          Colors.transparent,
          const Color(0xFF38BDF8).withValues(alpha: 0.65),
          const Color(0xFF818CF8).withValues(alpha: 0.55),
          Colors.transparent,
          Colors.transparent,
        ],
        stops: const [0.0, 0.14, 0.26, 0.42, 1.0],
      ).createShader(rect);

    canvas.drawRRect(rrect, paint);
  }

  @override
  bool shouldRepaint(covariant _AiBorderSweepPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.borderRadius != borderRadius;
  }
}
