import 'package:material_ui/material_ui.dart';

import 'package:prasanth_portfolio/core/theme/portfolio_theme.dart';

/// Vector LinkedIn ("in") icon aligned to the 24x24 Material icon grid and
/// tinted with the active theme accent so it matches sibling Material icons.
class LinkedInIcon extends StatelessWidget {
  const LinkedInIcon({
    super.key,
    this.size = 18,
    this.color,
    this.outlined = false,
  });

  final double size;
  final Color? color;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final resolvedColor = color ?? PortfolioTheme.accentFor(context);

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _LinkedInPainter(
          color: resolvedColor,
          outlined: outlined,
        ),
      ),
    );
  }
}

class _LinkedInPainter extends CustomPainter {
  const _LinkedInPainter({
    required this.color,
    required this.outlined,
  });

  final Color color;
  final bool outlined;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24.0;
    final box = RRect.fromRectAndRadius(
      Rect.fromLTWH(2.2 * s, 2.2 * s, 19.6 * s, 19.6 * s),
      Radius.circular(3.6 * s),
    );

    final letters = Path()
      // "i" dot
      ..addOval(
        Rect.fromCircle(center: Offset(7.45 * s, 7.65 * s), radius: 1.45 * s),
      )
      // "i" stem
      ..addRect(
        Rect.fromLTWH(6.2 * s, 10.35 * s, 2.5 * s, 7.45 * s),
      )
      // "n" arch & stems
      ..moveTo(10.55 * s, 10.35 * s)
      ..lineTo(12.9 * s, 10.35 * s)
      ..lineTo(12.9 * s, 11.45 * s)
      ..cubicTo(
        13.4 * s,
        10.55 * s,
        14.35 * s,
        10.1 * s,
        15.55 * s,
        10.1 * s,
      )
      ..cubicTo(
        17.55 * s,
        10.1 * s,
        18.2 * s,
        11.35 * s,
        18.2 * s,
        13.4 * s,
      )
      ..lineTo(18.2 * s, 17.8 * s)
      ..lineTo(15.7 * s, 17.8 * s)
      ..lineTo(15.7 * s, 13.8 * s)
      ..cubicTo(
        15.7 * s,
        12.7 * s,
        15.4 * s,
        12.1 * s,
        14.45 * s,
        12.1 * s,
      )
      ..cubicTo(
        13.4 * s,
        12.1 * s,
        13.05 * s,
        12.8 * s,
        13.05 * s,
        13.8 * s,
      )
      ..lineTo(13.05 * s, 17.8 * s)
      ..lineTo(10.55 * s, 17.8 * s)
      ..close();

    if (outlined) {
      final strokePaint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7 * s;
      canvas.drawRRect(box, strokePaint);

      final fillPaint = Paint()
        ..color = color
        ..style = PaintingStyle.fill;
      canvas.drawPath(letters, fillPaint);
    } else {
      final cutout = Path()
        ..fillType = PathFillType.evenOdd
        ..addRRect(box)
        ..addPath(letters, Offset.zero);
      canvas.drawPath(
        cutout,
        Paint()
          ..color = color
          ..style = PaintingStyle.fill,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _LinkedInPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.outlined != outlined;
  }
}
