import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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
      themeMode: ThemeMode.light,

      // 'home' specifies the first screen (widget) the user sees.
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold provides the standard layout structure (like an AppBar, body, etc.).
    return Scaffold(
      // AppBar is the header/navigation bar at the top of the screen.
      appBar: AppBar(
        title: Text('My First Mobile App'),
        centerTitle: true,

        // The background color of the AppBar.
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        
        // The 'actions' property is a list of widgets displayed on the right side of the AppBar.
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
          //the size box is used to add empty space
          SizedBox(width: 10),
          Icon(Icons.account_circle, size: 28, color: Colors.grey),
        ],
      ),
    );
  }
}
