import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Builds and caches light/dark [ThemeData] for instant theme switching.
abstract final class PortfolioTheme {
  static final ThemeData lightTheme = buildTheme(brightness: Brightness.light);
  static final ThemeData darkTheme = buildTheme(brightness: Brightness.dark);

  static Color accentFor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.skyBlue
        : AppColors.primaryBlue;
  }

  static Color mutedTextFor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.darkMutedText
        : AppColors.lightMutedText;
  }

  static ThemeData buildTheme({required Brightness brightness}) {
    final isDark = brightness == Brightness.dark;
    final scaffoldBg =
        isDark ? AppColors.darkScaffoldBg : AppColors.lightScaffoldBg;
    final cardBg = isDark ? AppColors.darkCardBg : AppColors.lightCardBg;
    final fieldFill =
        isDark ? AppColors.darkFieldFill : AppColors.lightFieldFill;
    final borderCol = isDark ? AppColors.darkBorder : AppColors.lightBorder;
    final mutedText =
        isDark ? AppColors.darkMutedText : AppColors.lightSubtleMutedText;
    final primaryText =
        isDark ? AppColors.darkPrimaryText : AppColors.lightPrimaryText;

    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primaryBlue,
      brightness: brightness,
      primary: AppColors.primaryBlue,
      onPrimary: Colors.white,
      secondary: isDark ? AppColors.skyBlue : AppColors.primaryBlueHover,
      onSecondary: Colors.white,
      surface: scaffoldBg,
      onSurface: primaryText,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      cardTheme: CardThemeData(
        color: cardBg,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: borderCol, width: 1),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) {
              return AppColors.primaryBlue.withValues(alpha: 0.45);
            }
            if (states.contains(WidgetState.hovered) ||
                states.contains(WidgetState.pressed)) {
              return AppColors.primaryBlueHover;
            }
            return AppColors.primaryBlue;
          }),
          foregroundColor: const WidgetStatePropertyAll<Color>(Colors.white),
          iconColor: const WidgetStatePropertyAll<Color>(Colors.white),
          overlayColor: WidgetStatePropertyAll<Color>(
            Colors.white.withValues(alpha: 0.12),
          ),
          minimumSize: const WidgetStatePropertyAll<Size>(Size(0, 46)),
          padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
            EdgeInsets.symmetric(horizontal: 22, vertical: 13),
          ),
          elevation: const WidgetStatePropertyAll<double>(0),
          textStyle: const WidgetStatePropertyAll<TextStyle>(
            TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 14,
              letterSpacing: 0.2,
            ),
          ),
          shape: WidgetStatePropertyAll<OutlinedBorder>(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: isDark ? AppColors.skyBlue : AppColors.primaryBlue,
          side: BorderSide(
            color: (isDark ? AppColors.skyBlue : AppColors.primaryBlue)
                .withValues(alpha: 0.5),
            width: 1.3,
          ),
          minimumSize: const Size(0, 46),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryText,
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: fieldFill,
        side: BorderSide(
          color: isDark ? AppColors.darkChipBorder : AppColors.lightChipBorder,
        ),
        labelStyle: TextStyle(
          color: primaryText,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: fieldFill,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        hintStyle: TextStyle(
          color: mutedText,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        labelStyle: TextStyle(color: mutedText, fontSize: 14),
        prefixIconColor: isDark ? AppColors.skyBlue : AppColors.primaryBlue,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: isDark ? AppColors.skyBlue : AppColors.primaryBlue,
            width: 1.5,
          ),
        ),
      ),
      dividerColor: borderCol,
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
