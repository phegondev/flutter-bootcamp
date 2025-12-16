import 'package:flutter/material.dart';
import 'package:flutter_app/pages/home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}



class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  // ---------------- TOGGLE & SAVE THEME ----------------
  void _toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });

    // Save the user's choice to phone storage(shared preference)
    prefs.setBool('isDarkMode', _themeMode == ThemeMode.dark);
  }

  // This function reads the saved theme from the phone storage
  Future<void> _loadSavedTheme() async {
    final prefs = await SharedPreferences.getInstance();

    final bool isDarkMode = prefs.getBool('isDarkMode') ?? false;

    setState(() {
      _themeMode = isDarkMode ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  void initState() {
    super.initState();
    _loadSavedTheme();
  }

  @override
  Widget build(BuildContext context) {
    // MaterialApp provides the structure for a Material Design application.
    return MaterialApp(
      title: "My First Mobile App",
      debugShowCheckedModeBanner: false,

      // --- Light Theme Setup ---
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),

      // --- Dark Theme Setup (Optional) ---
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),

      // Forces the app to always use the light theme.
      themeMode: _themeMode,

      // 'home' specifies the first screen (widget) the user sees.
      home: HomePage(
        onThemeToggle: _toggleTheme,
        isDarkMode: _themeMode == ThemeMode.dark,
      ),
    );
  }
}
