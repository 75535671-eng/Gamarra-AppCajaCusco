import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Tema Material 3 alineado al branding Caja Cusco.
ThemeData buildAppTheme() {
  final baseScheme = ColorScheme.fromSeed(
    seedColor: AppColors.primaryRed,
    brightness: Brightness.light,
    primary: AppColors.primaryRed,
    onPrimary: AppColors.white,
    secondary: AppColors.darkRed,
    onSecondary: AppColors.white,
    tertiary: AppColors.accentYellow,
    onTertiary: AppColors.softBlack,
    surface: AppColors.white,
    onSurface: AppColors.softBlack,
    error: AppColors.darkRed,
    onError: AppColors.white,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: baseScheme,
    scaffoldBackgroundColor: AppColors.backgroundMint,
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.white,
      foregroundColor: AppColors.softBlack,
    ),
    cardTheme: CardThemeData(
      color: AppColors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      shadowColor: AppColors.cardShadow,
      surfaceTintColor: Colors.transparent,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primaryRed, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.primaryRed,
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.white,
      indicatorColor: AppColors.accentYellow.withValues(alpha: 0.35),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return TextStyle(
          fontSize: 12,
          fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          color: selected ? AppColors.darkRed : AppColors.softBlack.withValues(alpha: 0.65),
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return IconThemeData(
          color: selected ? AppColors.darkRed : AppColors.softBlack.withValues(alpha: 0.55),
          size: 24,
        );
      }),
    ),
    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        fontWeight: FontWeight.w700,
        color: AppColors.softBlack,
        letterSpacing: -0.5,
      ),
      titleMedium: TextStyle(fontWeight: FontWeight.w600, color: AppColors.softBlack),
      bodyLarge: TextStyle(color: AppColors.softBlack, height: 1.35),
      bodyMedium: TextStyle(color: AppColors.softBlack, height: 1.35),
      labelLarge: TextStyle(fontWeight: FontWeight.w600),
    ),
  );
}
