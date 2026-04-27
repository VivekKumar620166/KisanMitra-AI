import 'package:flutter/material.dart';

class AgriColors {
  AgriColors._();

  static const Color bgDark = Color(0xFF0A140F);
  static const Color surfaceCard = Color(0xFF122119);
  static const Color border = Color(0xFF244032);
  static const Color leafGreen = Color(0xFF22C55E);
  static const Color leafGreenBg = Color(0x2422C55E);
  static const Color harvestAmber = Color(0xFFF59E0B);
  static const Color harvestAmberBg = Color(0x24F59E0B);
  static const Color textPrimary = Color(0xFFF3FAF5);
  static const Color textSecondary = Color(0xFF9BB4A5);
}

class AgriDimens {
  AgriDimens._();

  static const double spaceSm = 8;
  static const double spaceMd = 12;
  static const double spaceLg = 16;
  static const double radiusCard = 14;
  static const double radiusChip = 8;
}

class AgriTheme {
  AgriTheme._();

  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AgriColors.bgDark,
        colorScheme: const ColorScheme.dark(
          primary: AgriColors.leafGreen,
          secondary: AgriColors.harvestAmber,
          surface: AgriColors.surfaceCard,
        ),
      );
}
