import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:prasanth_portfolio/core/theme/app_colors.dart';
import 'package:prasanth_portfolio/core/theme/portfolio_theme.dart';

class ContactActionTile extends StatefulWidget {
  const ContactActionTile({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
    this.icon,
    this.leadingIcon,
    this.copyValue,
  }) : assert(icon != null || leadingIcon != null);

  final IconData? icon;
  final Widget? leadingIcon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final String? copyValue;

  @override
  State<ContactActionTile> createState() => _ContactActionTileState();
}

class _ContactActionTileState extends State<ContactActionTile> {
  bool _hovered = false;

  Future<void> _copyToClipboard() async {
    final text = widget.copyValue;
    if (text == null || text.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied ${widget.label}: $text')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = PortfolioTheme.accentFor(context);
    final tileBg = isDark ? AppColors.darkSubtleBg : AppColors.lightScaffoldBg;
    final borderColor = _hovered
        ? AppColors.primaryBlue.withValues(alpha: 0.8)
        : (isDark ? AppColors.darkBorder : AppColors.lightBorder);

    return RepaintBoundary(
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Container(
          decoration: BoxDecoration(
            color: tileBg,
            borderRadius: BorderRadius.circular(13),
            border: Border.all(color: borderColor, width: _hovered ? 1.4 : 1),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(13),
            onTap: widget.onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue.withValues(alpha: 0.13),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: widget.leadingIcon ??
                          Icon(widget.icon, color: accent, size: 18),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.label,
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: isDark
                                    ? AppColors.darkMutedText
                                    : AppColors.lightSubtleMutedText,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          widget.value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (widget.copyValue != null)
                    IconButton(
                      onPressed: _copyToClipboard,
                      tooltip: 'Copy ${widget.label}',
                      visualDensity: VisualDensity.compact,
                      icon: Icon(
                        Icons.copy_rounded,
                        size: 16,
                        color: isDark
                            ? AppColors.darkMutedText
                            : AppColors.lightSubtleMutedText,
                      ),
                    ),
                  Icon(
                    Icons.arrow_outward_rounded,
                    size: 17,
                    color: _hovered ? accent : null,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
