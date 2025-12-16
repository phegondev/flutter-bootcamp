import 'package:flutter/material.dart';
import 'package:flutter_app/widgets/my_card_widget.dart';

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

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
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
      home: HomeScreen(
        onThemeToggle: _toggleTheme,
        isDarkMode: _themeMode == ThemeMode.dark,
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final VoidCallback onThemeToggle;
  final bool isDarkMode;

  const HomeScreen({
    super.key,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

//_The class is private. and can only be accessed withing this dart file
class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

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
          IconButton(
            onPressed: widget.onThemeToggle,
            tooltip: 'Toggle Theme',
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
          ),

          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
          //the size box is used to add empty space
          // SizedBox(width: 10),
          // Icon(Icons.account_circle, size: 28, color: Colors.grey),
        ],
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Cards Demonstration',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            //REUSABLE CARD CUSTOM WIDGET
            MyCardWidget(
              color: Colors.blue,
              elevation: 1.0,
              title: 'Card 1: Account Summary',
              subtitle:
                  'Standard shadow (elevation 4.0) for main content blocks.',
              icon: Icons.account_circle,
            ),

            SizedBox(height: 10),

            MyCardWidget(
              color: Colors.green,
              elevation: 1.0,
              title: 'Card 2: Priority Alert',
              subtitle:
                  'Standard shadow (elevation 4.0) for main content blocks.',
              icon: Icons.priority_high,
            ),

            SizedBox(height: 10),

            MyCardWidget(
              color: Colors.purple,
              elevation: 1.0,
              title: 'Card 3: Setting Icon',
              subtitle:
                  'Standard shadow (elevation 4.0) for main content blocks.',
              icon: Icons.settings_applications,
            ),

            SizedBox(height: 10),

            MyCardWidget(
              color: Colors.black,
              elevation: 1.0,
              title: 'Card 4: Account Summary',
              subtitle:
                  'Standard shadow (elevation 4.0) for main content blocks.',
              icon: Icons.account_circle,
            ),

            SizedBox(height: 10),

            SizedBox(height: 1000),
            Center(child: Text("...Scrolable area ends")),
          ],
        ),
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,

        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },

        destinations: [
          // 1. Home Page Tab (Left)
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),

          NavigationDestination(
            icon: Icon(Icons.contact_page_outlined),
            selectedIcon: Icon(Icons.contact_page),
            label: 'Contact',
          ),

          // 3. Profile Page Tab (Right)
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
