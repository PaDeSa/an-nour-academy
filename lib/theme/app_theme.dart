import 'package:flutter/material.dart';

/// Vert principal de l'identité visuelle de Noreyni Academy.
const kPrimaryGreen = Color(0xFF1B7F3D);

/// Accent doré utilisé pour les éléments mis en avant (bannière, badges).
const kGold = Color(0xFFD4AF37);

/// Couleur de fond générale de l'application.
const kBackground = Color(0xFFF4F6F5);

ThemeData buildAppTheme() {
  final colorScheme = ColorScheme.fromSeed(seedColor: kPrimaryGreen);
  return ThemeData(
    colorScheme: colorScheme,
    useMaterial3: true,
    scaffoldBackgroundColor: kBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: kPrimaryGreen,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      iconTheme: IconThemeData(color: Colors.white),
    ),
    cardTheme: CardThemeData(
      elevation: 1,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: EdgeInsets.zero,
    ),
  );
}
