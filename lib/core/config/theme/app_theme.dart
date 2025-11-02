import 'package:flutter/material.dart';
import 'colors.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: CoveColors.primary,
    colorScheme: ColorScheme.light(
      primary: CoveColors.primary,
      secondary: CoveColors.secondary,
      background: CoveColors.backgroundLight,
      surface: CoveColors.surfaceLight,
      onPrimary: CoveColors.onPrimaryLight,
      onSecondary: CoveColors.onSecondaryLight,
      onBackground: CoveColors.textPrimaryLight,
      onSurface: CoveColors.textPrimaryLight,
      error: CoveColors.errorLight,
      onError: CoveColors.onPrimaryLight,
      errorContainer: CoveColors.errorContainerLight,
      surfaceContainer: CoveColors.surfaceLight,
      primaryContainer: CoveColors.lightPurple, 
      onPrimaryContainer: CoveColors.primary,
    ),
    scaffoldBackgroundColor: CoveColors.backgroundLight,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: CoveColors.backgroundLight, 
      selectedItemColor: CoveColors.primary, 
      unselectedItemColor: CoveColors.inactiveGrey, 
      elevation: 0, // Sin sombra
      type: BottomNavigationBarType.fixed, 
      showUnselectedLabels: true,
    ),
    cardTheme: CardThemeData(
      elevation: 2, 
      shadowColor: Colors.black.withOpacity(0.05),
      surfaceTintColor: Colors.transparent, 
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20), 
      ),
    ),
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: CoveColors.backgroundLight,
      foregroundColor: CoveColors.textPrimaryLight,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: CoveColors.primary,
      foregroundColor: CoveColors.onPrimaryLight,
      shape: const CircleBorder(),
      elevation: 4,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return CoveColors.primary;
        }
        return null; 
      }),
      trackColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return CoveColors.primary.withOpacity(
            0.5,
          );
        }
        return null; 
      }),
    ),
    textTheme: const TextTheme(
      headlineMedium: TextStyle(color: CoveColors.textPrimaryLight),
      bodyMedium: TextStyle(color: CoveColors.textSecondaryLight),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor:
        CoveColors.primaryLight, 
    colorScheme: ColorScheme.dark(
      primary: CoveColors.primaryLight,
      secondary: CoveColors.secondary,
      background: CoveColors.backgroundDark,
      surface: CoveColors.surfaceDark,
      onPrimary: CoveColors.onPrimaryDark,
      onSecondary: CoveColors.onSecondaryDark,
      onBackground: CoveColors.textPrimaryDark,
      onSurface: CoveColors.textPrimaryDark,
      error: CoveColors.errorDark,
      onError: CoveColors.onPrimaryDark,
      errorContainer: CoveColors.errorContainerDark,
      surfaceContainer: CoveColors.surfaceDark,
      primaryContainer: CoveColors.primaryLight.withOpacity(0.1),
      onPrimaryContainer: CoveColors.primaryLight,
    ),
    scaffoldBackgroundColor: CoveColors.backgroundDark,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: CoveColors.backgroundDark, 
      selectedItemColor: CoveColors.primaryLight, 
      unselectedItemColor: Colors.grey.shade600,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: true,
    ),
    cardTheme: CardThemeData(
      elevation: 0, 
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: CoveColors.surfaceDark,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: CoveColors.primaryLight,
      foregroundColor: CoveColors.onPrimaryDark,
      shape: const CircleBorder(),
    ),
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: CoveColors.backgroundDark,
      foregroundColor: CoveColors.textPrimaryDark,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return CoveColors.primaryLight;
        }
        return Colors.grey.shade400; 
      }),
      trackColor: MaterialStateProperty.resolveWith((states) {
        if (states.contains(MaterialState.selected)) {
          return CoveColors.primaryLight.withOpacity(
            0.5,
          );
        }
        return Colors.grey.withOpacity(0.3); 
      }),
    ),
    textTheme: const TextTheme(
      headlineMedium: TextStyle(color: CoveColors.textPrimaryDark),
      bodyMedium: TextStyle(color: CoveColors.textSecondaryDark),
    ),
  );
}
