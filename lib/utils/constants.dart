import 'package:flutter/material.dart';

// Seed color for the app. Change this to rebrand the app quickly.
const Color primaryColor = Color(0xFF6750A4);

final ColorScheme lightColorScheme = ColorScheme.fromSeed(
  seedColor: primaryColor,
  brightness: Brightness.light,
);

final ColorScheme darkColorScheme = ColorScheme.fromSeed(
  seedColor: primaryColor,
  brightness: Brightness.dark,
);

ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  colorScheme: lightColorScheme,
  scaffoldBackgroundColor: lightColorScheme.surface,
  appBarTheme: AppBarTheme(
    backgroundColor: lightColorScheme.surface,
    foregroundColor: lightColorScheme.onSurface,
    elevation: 1,
    centerTitle: false,
    surfaceTintColor: lightColorScheme.surfaceTint,
    titleTextStyle: TextStyle(
      color: lightColorScheme.onSurface,
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      minimumSize: const Size.fromHeight(48),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      backgroundColor: lightColorScheme.primaryContainer,
      foregroundColor: lightColorScheme.onPrimaryContainer,
      elevation: 2,
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      minimumSize: const Size.fromHeight(48),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      side: BorderSide(color: lightColorScheme.outline),
      foregroundColor: lightColorScheme.primary,
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: lightColorScheme.primary),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: lightColorScheme.surfaceContainerHighest,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    hintStyle: TextStyle(
      color: lightColorScheme.onSurface.withAlpha((0.6 * 255).round()),
    ),
  ),
  cardTheme: CardThemeData(
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
    color: lightColorScheme.surface,
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: lightColorScheme.secondaryContainer,
    foregroundColor: lightColorScheme.onSecondaryContainer,
    elevation: 4,
  ),
  listTileTheme: ListTileThemeData(
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    tileColor: lightColorScheme.surface,
    textColor: lightColorScheme.onSurface,
  ),
  snackBarTheme: SnackBarThemeData(
    backgroundColor: lightColorScheme.surfaceContainerHighest,
    contentTextStyle: TextStyle(color: lightColorScheme.onSurface),
  ),
  textTheme: TextTheme(
    headlineLarge: TextStyle(
        color: lightColorScheme.onSurface, fontWeight: FontWeight.w700),
    headlineMedium: TextStyle(
        color: lightColorScheme.onSurface, fontWeight: FontWeight.w600),
    bodyMedium: TextStyle(color: lightColorScheme.onSurface),
  ),
);

ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  colorScheme: darkColorScheme,
  scaffoldBackgroundColor: darkColorScheme.surface,
  appBarTheme: AppBarTheme(
    backgroundColor: darkColorScheme.surface,
    foregroundColor: darkColorScheme.onSurface,
    elevation: 1,
    centerTitle: false,
    surfaceTintColor: darkColorScheme.surfaceTint,
    titleTextStyle: TextStyle(
      color: darkColorScheme.onSurface,
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      minimumSize: const Size.fromHeight(48),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      backgroundColor: darkColorScheme.primaryContainer,
      foregroundColor: darkColorScheme.onPrimaryContainer,
      elevation: 2,
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      minimumSize: const Size.fromHeight(48),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      side: BorderSide(color: darkColorScheme.outline),
      foregroundColor: darkColorScheme.primary,
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: darkColorScheme.primary),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: darkColorScheme.surfaceContainerHighest,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    hintStyle: TextStyle(
      color: darkColorScheme.onSurface.withAlpha((0.6 * 255).round()),
    ),
  ),
  cardTheme: CardThemeData(
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
    color: darkColorScheme.surface,
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: darkColorScheme.secondaryContainer,
    foregroundColor: darkColorScheme.onSecondaryContainer,
    elevation: 4,
  ),
  listTileTheme: ListTileThemeData(
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    tileColor: darkColorScheme.surface,
    textColor: darkColorScheme.onSurface,
  ),
  snackBarTheme: SnackBarThemeData(
    backgroundColor: darkColorScheme.surfaceContainerHighest,
    contentTextStyle: TextStyle(color: darkColorScheme.onSurface),
  ),
  textTheme: TextTheme(
    headlineLarge: TextStyle(
        color: darkColorScheme.onSurface, fontWeight: FontWeight.w700),
    headlineMedium: TextStyle(
        color: darkColorScheme.onSurface, fontWeight: FontWeight.w600),
    bodyMedium: TextStyle(color: darkColorScheme.onSurface),
  ),
);
