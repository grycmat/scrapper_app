import 'package:flutter/material.dart';
import 'colors.dart';

/// Global app theme for FreshScan / Warzywa.
///
/// A dark theme tuned to the forest-green palette in [AppColors].
/// Import `AppTheme.dark` into your `MaterialApp(theme: ...)`.
class AppTheme {
  AppTheme._();

  /// Default font family. Swap to your bundled font (e.g. 'Inter', 'Manrope')
  /// once registered in pubspec.yaml — falls back to the platform sans.
  static const String fontFamily = 'Manrope';

  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);

    final colorScheme = const ColorScheme.dark(
      brightness: Brightness.dark,
      primary: AppColors.mint,
      onPrimary: AppColors.onMint,
      secondary: AppColors.priceGreen,
      onSecondary: AppColors.onMint,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
      surfaceContainerHighest: AppColors.surfaceVariant,
      error: AppColors.danger,
      onError: AppColors.textPrimary,
      outline: AppColors.border,
    );

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: colorScheme,
      canvasColor: AppColors.background,
      dividerColor: AppColors.border,
      splashColor: AppColors.mint.withValues(alpha: 0.08),
      highlightColor: AppColors.mint.withValues(alpha: 0.06),
      textTheme: _textTheme(base.textTheme),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        foregroundColor: AppColors.textPrimary,
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: AppColors.mint,
        ),
      ),
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.border),
        ),
        margin: EdgeInsets.zero,
      ),
    );
  }

  static TextTheme _textTheme(TextTheme base) {
    TextStyle s(double size, FontWeight weight,
        {Color color = AppColors.textPrimary, double? height, double? spacing}) {
      return TextStyle(
        fontFamily: fontFamily,
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: spacing,
      );
    }

    return base.copyWith(
      // Big display prices — e.g. "$3.99", "$3.49".
      displayLarge: s(34, FontWeight.w800, color: AppColors.priceGreen),
      // Screen / wordmark title.
      headlineMedium: s(24, FontWeight.w700),
      // Section headers — "Local Index", product names.
      titleLarge: s(22, FontWeight.w700),
      // Card titles — "Market Volatility", provider names.
      titleMedium: s(18, FontWeight.w700),
      // Standard body.
      bodyLarge: s(16, FontWeight.w400, color: AppColors.textSecondary, height: 1.4),
      bodyMedium: s(14, FontWeight.w500, color: AppColors.textSecondary),
      // Captions / meta — "1.2 mi", "/lb".
      labelLarge: s(13, FontWeight.w600, color: AppColors.textSecondary),
      labelMedium: s(12, FontWeight.w600,
          color: AppColors.textTertiary, spacing: 0.5),
    );
  }
}
