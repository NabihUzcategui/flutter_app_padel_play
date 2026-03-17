import 'package:flutter/material.dart';

/// Centralized color palette for the app.
/// All colors used across the app are defined here for easy customization.
class AppColors {
  AppColors._();

  // ─── Brand / Primary ────────────────────────────────────────────────
  static const primaryGreen = Color(
    0xFF2E7D32,
  );
  static const primaryGreenLight = Color(
    0xFF66BB6A,
  );

  // ─── Team Colors (Light Mode) ───────────────────────────────────────
  static const team1 = Color(
    0xFF1565C0,
  ); // Blue
  static const team2 = Color(
    0xFFC62828,
  ); // Red

  // ─── Team Colors (Dark Mode) ────────────────────────────────────────
  static const team1Dark = Color(
    0xFF42A5F5,
  );
  static const team2Dark = Color(
    0xFFEF5350,
  );

  // ─── Light Theme Surfaces ───────────────────────────────────────────
  static const lightBackground = Color(
    0xFFF8F9FA,
  );
  static const lightSurface = Colors.white;

  // ─── Dark Theme Surfaces ────────────────────────────────────────────
  static const darkBackground = Color(
    0xFF121212,
  );
  static const darkSurface = Color(
    0xFF1E1E1E,
  );

  // ─── Helpers ────────────────────────────────────────────────────────

  /// Returns the appropriate team 1 color based on brightness.
  static Color team1Color(
    Brightness brightness,
  ) {
    return brightness ==
            Brightness.dark
        ? team1Dark
        : team1;
  }

  /// Returns the appropriate team 2 color based on brightness.
  static Color team2Color(
    Brightness brightness,
  ) {
    return brightness ==
            Brightness.dark
        ? team2Dark
        : team2;
  }
}
