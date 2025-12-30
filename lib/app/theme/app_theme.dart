import 'package:flutter/material.dart';

/// Instead of hard-coding Colors.blue in every widget, we define it here.
/// If you want to change the app's brand from Blue to Purple, you only
/// have to change it in this one file!
class AppTheme {
  // 1. LIGHT THEME CONFIGURATION
  static ThemeData lightTheme = ThemeData(
    // Sets the overall aesthetic to Light
    brightness: Brightness.light,

    // The main color used for buttons and active states
    primaryColor: Colors.blue,

    // ColorScheme is the modern way to define a color palette in Flutter
    colorScheme: ColorScheme.light(
      primary: Colors.blue,
      secondary: Colors.green, // Used for accents like floating action buttons
    ),

    // Customizes the look of all AppBars across the app
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white, // Color for the title text and icons
    ),
  );

  // 2. DARK THEME CONFIGURATION
  static ThemeData darkTheme = ThemeData(
    // Sets the aesthetic to Dark (dark backgrounds, light text)
    brightness: Brightness.dark,

    // A more subtle color for the eyes at night
    primaryColor: Colors.blueGrey,

    colorScheme: ColorScheme.dark(
      primary: Colors.blueGrey,
      secondary: Colors.green,
    ),

    appBarTheme: const AppBarTheme(backgroundColor: Colors.blueGrey),
  );
}
