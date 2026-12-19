import 'package:material_ui/material_ui.dart';

import 'package:prasanth_portfolio/core/theme/app_colors.dart';

class TechChip extends StatelessWidget {
  const TechChip({
    super.key,
    required this.label,
    required this.isDark,
  });

  final String label;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkFieldFill : AppColors.lightFieldFill,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isDark ? AppColors.darkChipBorder : AppColors.lightChipBorder,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
          color: isDark ? AppColors.darkChipText : AppColors.lightChipText,
        ),
      ),
    );
  }
}
