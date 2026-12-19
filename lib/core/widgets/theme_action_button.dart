import 'package:material_ui/material_ui.dart';

import 'package:prasanth_portfolio/core/theme/app_colors.dart';
import 'package:prasanth_portfolio/core/theme/portfolio_theme.dart';

class ThemeActionButton extends StatefulWidget {
  const ThemeActionButton({
    super.key,
    required this.label,
    this.icon,
    this.leadingIcon,
    required this.filled,
    required this.onPressed,
  }) : assert(icon != null || leadingIcon != null);

  final String label;
  final IconData? icon;
  final Widget? leadingIcon;
  final bool filled;
  final VoidCallback onPressed;

  @override
  State<ThemeActionButton> createState() => _ThemeActionButtonState();
}

class _ThemeActionButtonState extends State<ThemeActionButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final basePrimary = Theme.of(context).colorScheme.primary;
    final accent = PortfolioTheme.accentFor(context);

    final bgColor = widget.filled
        ? basePrimary
        : (isDark ? AppColors.darkFieldFill : Colors.white);
    final fgColor = widget.filled
        ? Colors.white
        : (isDark ? Colors.white : AppColors.lightPrimaryText);
    final borderColor = widget.filled
        ? basePrimary
        : (_hovered ? accent : basePrimary.withValues(alpha: 0.7));

    return RepaintBoundary(
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: AnimatedScale(
          scale: _hovered ? 1.03 : 1.0,
          duration: const Duration(milliseconds: 140),
          child: Material(
            color: bgColor,
            borderRadius: BorderRadius.circular(12),
            elevation: _hovered ? 4 : 1,
            shadowColor: basePrimary.withValues(alpha: 0.25),
            child: InkWell(
              onTap: widget.onPressed,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: borderColor, width: 1.5),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    widget.leadingIcon ??
                        Icon(
                          widget.icon,
                          size: 18,
                          color: widget.filled ? Colors.white : accent,
                        ),
                    const SizedBox(width: 8),
                    Text(
                      widget.label,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                        color: fgColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
