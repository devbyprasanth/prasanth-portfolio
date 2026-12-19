import 'package:material_ui/material_ui.dart';

import '../../../../../core/theme/app_colors.dart';

/// Compact animated pill switch for toggling between light and dark themes.
class ThemeModeSwitch extends StatelessWidget {
  const ThemeModeSwitch({
    super.key,
    required this.isDarkMode,
    required this.onChanged,
  });

  final bool isDarkMode;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final tooltip =
        isDarkMode ? 'Switch to Light Mode' : 'Switch to Dark Mode';
    final trackColor =
        isDarkMode ? AppColors.darkFieldFill : AppColors.lightFieldFill;
    final borderColor =
        isDarkMode ? AppColors.darkChipBorder : AppColors.lightChipBorder;
    final thumbColor =
        isDarkMode ? AppColors.primaryBlue : const Color(0xFFF59E0B);

    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        toggled: isDarkMode,
        label: tooltip,
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: onChanged,
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 58,
              height: 32,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: trackColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: borderColor, width: 1.2),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: Icon(
                          Icons.light_mode_rounded,
                          size: 14,
                          color: isDarkMode
                              ? AppColors.darkMutedText
                              : Colors.transparent,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: Icon(
                          Icons.dark_mode_rounded,
                          size: 14,
                          color: isDarkMode
                              ? Colors.transparent
                              : AppColors.lightSubtleMutedText,
                        ),
                      ),
                    ],
                  ),
                  Align(
                    alignment: isDarkMode
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: thumbColor,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        isDarkMode
                            ? Icons.dark_mode_rounded
                            : Icons.light_mode_rounded,
                        size: 14,
                        color: Colors.white,
                      ),
                    ),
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
