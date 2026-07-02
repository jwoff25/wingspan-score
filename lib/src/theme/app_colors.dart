import 'package:flutter/material.dart';

/// Wingspan-inspired color tokens for light and dark themes.
abstract final class AppColors {
  // Light palette
  static const Color lightPrimary = Color(0xFF2D6A4F);
  static const Color lightSecondary = Color(0xFF457B9D);
  static const Color lightSurface = Color(0xFFF8F4EF);
  static const Color lightAccent = Color(0xFFD4A373);
  static const Color lightOnPrimary = Colors.white;
  static const Color lightOnSurface = Color(0xFF1A1C19);
  static const Color lightCard = Colors.white;
  static const Color lightDivider = Color(0xFFE0D8CE);

  // Dark palette
  static const Color darkPrimary = Color(0xFF52B788);
  static const Color darkSecondary = Color(0xFF74C0E3);
  static const Color darkSurface = Color(0xFF1A1C19);
  static const Color darkAccent = Color(0xFFE9C46A);
  static const Color darkOnPrimary = Color(0xFF1A1C19);
  static const Color darkOnSurface = Color(0xFFF8F4EF);
  static const Color darkCard = Color(0xFF2A2D28);
  static const Color darkDivider = Color(0xFF3D4039);

  // App bar gradient
  static const Color gradientStart = Color(0xFF2D6A4F);
  static const Color gradientEnd = Color(0xFF457B9D);
  static const Color gradientStartDark = Color(0xFF1B4332);
  static const Color gradientEndDark = Color(0xFF2A6F97);

  // Goal board chip colors
  static const Color boardBlue = Color(0xFF457B9D);
  static const Color boardGreen = Color(0xFF2D6A4F);
  static const Color boardDuet = Color(0xFFD4A373);

  static Color boardColor(String boardType) {
    switch (boardType) {
      case 'Green':
        return boardGreen;
      case 'Duet':
        return boardDuet;
      case 'Blue':
      default:
        return boardBlue;
    }
  }

  // Player avatar colors (cycle through for list items)
  static const List<Color> avatarColors = [
    Color(0xFF2D6A4F),
    Color(0xFF457B9D),
    Color(0xFFD4A373),
    Color(0xFF6A4C93),
    Color(0xFFE76F51),
  ];
}
