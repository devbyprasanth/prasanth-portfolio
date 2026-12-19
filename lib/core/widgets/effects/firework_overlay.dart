import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'ai_effects_config.dart';

/// Launches a short-lived, GPU-isolated firework particle burst in an overlay
/// and disposes itself cleanly when finished (zero idle cost).
abstract final class FireworkOverlay {
  static void show(BuildContext context, {Offset? origin}) {
    if (!AiEffectsConfig.enableActionFireworks ||
        MediaQuery.disableAnimationsOf(context)) {
      return;
    }

    final overlay = Overlay.maybeOf(context);
    if (overlay == null) return;

    final size = MediaQuery.sizeOf(context);
    final burstOrigin = origin ?? Offset(size.width * 0.5, size.height * 0.45);

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _FireworkBurstLayer(
        origin: burstOrigin,
        onComplete: () {
          if (entry.mounted) entry.remove();
        },
      ),
    );
    overlay.insert(entry);
  }

  /// Helper to find the global center of a [BuildContext]'s render box.
  static Offset? centerOf(BuildContext context) {
    final renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return null;
    return renderObject.localToGlobal(renderObject.size.center(Offset.zero));
  }
}

class _FireworkBurstLayer extends StatefulWidget {
  const _FireworkBurstLayer({
    required this.origin,
    required this.onComplete,
  });

  final Offset origin;
  final VoidCallback onComplete;

  @override
  State<_FireworkBurstLayer> createState() => _FireworkBurstLayerState();
}

class _FireworkBurstLayerState extends State<_FireworkBurstLayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_Particle> _particles;

  static const _palette = [
    Color(0xFF38BDF8),
    Color(0xFF2563EB),
    Color(0xFF5EEAD4),
    Color(0xFFA5B4FC),
    Color(0xFFFBBF24),
    Colors.white,
  ];

  @override
  void initState() {
    super.initState();
    final rng = math.Random(42);
    _particles = List.generate(28, (i) {
      final angle = (i / 28) * 2 * math.pi + (rng.nextDouble() - 0.5) * 0.25;
      final speed = 85.0 + rng.nextDouble() * 145.0;
      return _Particle(
        angle: angle,
        speed: speed,
        size: 2.2 + rng.nextDouble() * 2.4,
        color: _palette[i % _palette.length],
      );
    });

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1150),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          widget.onComplete();
        }
      });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: RepaintBoundary(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (_, _) {
              return CustomPaint(
                painter: _FireworkPainter(
                  origin: widget.origin,
                  progress: _controller.value,
                  particles: _particles,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Particle {
  const _Particle({
    required this.angle,
    required this.speed,
    required this.size,
    required this.color,
  });

  final double angle;
  final double speed;
  final double size;
  final Color color;
}

class _FireworkPainter extends CustomPainter {
  _FireworkPainter({
    required this.origin,
    required this.progress,
    required this.particles,
  });

  final Offset origin;
  final double progress;
  final List<_Particle> particles;

  @override
  void paint(Canvas canvas, Size size) {
    final eased = Curves.easeOutCubic.transform(progress);
    final fade = (1.0 - Curves.easeIn.transform(progress)).clamp(0.0, 1.0);
    final gravity = 70.0 * progress * progress;

    final paint = Paint()..style = PaintingStyle.fill;
    final trailPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (final p in particles) {
      final dx = math.cos(p.angle) * p.speed * eased;
      final dy = math.sin(p.angle) * p.speed * eased + gravity;
      final pos = origin + Offset(dx, dy);

      final tailOffset = origin + Offset(dx * 0.78, dy * 0.78 - gravity * 0.15);
      trailPaint
        ..color = p.color.withValues(alpha: 0.35 * fade)
        ..strokeWidth = p.size * 0.75;
      canvas.drawLine(tailOffset, pos, trailPaint);

      paint.color = p.color.withValues(alpha: 0.92 * fade);
      canvas.drawCircle(pos, p.size * (0.65 + 0.35 * fade), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _FireworkPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.origin != origin;
  }
}
