import 'package:flutter/material.dart';

/// Central color palette for the FreshScan / Warzywa app.
///
/// Derived from the dark-forest-green produce-tracker design.
/// Use these tokens everywhere — never hard-code hex values in widgets.
class AppColors {
  AppColors._();

  // ---------------------------------------------------------------------------
  // Backgrounds & surfaces
  // ---------------------------------------------------------------------------

  /// Primary scaffold background (deep forest green).
  static const Color background = Color(0xFF15241B);

  /// Slightly darker variant used at the bottom of background gradients.
  static const Color backgroundDeep = Color(0xFF11201A);

  /// Default card / panel surface.
  static const Color surface = Color(0xFF22332A);

  /// Lower-emphasis surface (filter chips, inset list rows).
  static const Color surfaceVariant = Color(0xFF1C2C22);

  /// Translucent surface used for the hero info overlay.
  static const Color surfaceOverlay = Color(0xCC1B2B22);

  /// Hairline borders around cards and chips.
  static const Color border = Color(0xFF34453A);

  /// Brighter border for highlighted / selected cards.
  static const Color borderActive = Color(0xFF4ED07C);

  // ---------------------------------------------------------------------------
  // Brand greens
  // ---------------------------------------------------------------------------

  /// Soft mint — brand wordmark, active pills, chart line, headline accents.
  static const Color mint = Color(0xFFA7E6B4);

  /// Bright price green — "best" prices, positive values.
  static const Color priceGreen = Color(0xFF4ED07C);

  /// Muted sage used as the filled background of the active nav tab.
  static const Color navActive = Color(0xFF3E6B50);

  // ---------------------------------------------------------------------------
  // Accents / status
  // ---------------------------------------------------------------------------

  /// Warning orange — chart "HIGH" marker, peaks.
  static const Color warning = Color(0xFFE8943E);

  /// Danger coral — above-average prices, alerts.
  static const Color danger = Color(0xFFE87E6E);

  // ---------------------------------------------------------------------------
  // Text & icons
  // ---------------------------------------------------------------------------

  static const Color textPrimary = Color(0xFFF4F7F4);
  static const Color textSecondary = Color(0xFF93A398);
  static const Color textTertiary = Color(0xFF6E7E72);

  /// Dark text for use on top of mint-colored fills.
  static const Color onMint = Color(0xFF12241A);

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  /// Translucent white for glassy circular icon buttons over imagery.
  static const Color glass = Color(0x33FFFFFF);
  static const Color glassBorder = Color(0x40FFFFFF);

  /// Background gradient for the scaffold.
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [background, backgroundDeep],
  );
}
