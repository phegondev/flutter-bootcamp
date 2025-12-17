import 'package:flutter/material.dart';
import 'package:flutter_app/pages/contact_page.dart';
import 'package:flutter_app/pages/form.dart';
import 'package:flutter_app/pages/profile_page.dart';


class HomePage extends StatefulWidget {
  final VoidCallback onThemeToggle;
  final bool isDarkMode;

  const HomePage({
    super.key,
    required this.onThemeToggle,
    required this.isDarkMode,
  });

  @override
  State<HomePage> createState() => _HomeScreenState();
}

//_The class is private. and can only be accessed withing this dart file
class _HomeScreenState extends State<HomePage> {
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

      body: _selectedIndex == 0
          ? MyFormWidget()
          : _selectedIndex == 1
          ? ContactPage()
          : ProfilePage(),


      // ---------------- BOTTOM NAV ----------------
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
