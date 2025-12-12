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



      // The 'body' is the main content area of the screen, below the AppBar.
      //Padding WIDGET & PROPERTIES
      body: Padding(
        //   // padding: const EdgeInsets.all(20.0),
        //   // padding: const EdgeInsets.fromLTRB(50.0, 20.0, 0, 0),
        padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),

        child: Container(
          height: 200,
          width: 150,

          // CONTAINER'S UNIQUE PROPERTY: 'decoration'
          // Creates a visible boundary (border) for the box.
          decoration: BoxDecoration(
            color: Colors.red.shade100,
            border: Border.all(color: Colors.red.shade700, width: 3),
            borderRadius: BorderRadius.circular(8.0),
          ),

          // CONTAINER'S PADDING: This creates INTERNAL space
          // It pushes the text content 30 pixels away from the red border on all sides.
          padding: EdgeInsets.all(30),

          // padding: EdgeInsets.fromLTRB(50, 20, 0, 10),
          child: Text(
            'Hello world wihin a container widget inside a padding widget',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15),
          ),
        ),
      ),



      bottomNavigationBar: NavigationBar(
        selectedIndex:
            0, //since this is a stateless widget we hardcoded it to zero
        // It runs when a user taps a bar item.
        onDestinationSelected: (int index) {
          // You would typically use a State widget (StatefulWidget) here
          // to update the selectedIndex and change the body content.
        },

        destinations: [
          // 1. Home Page Tab (Left)
          NavigationDestination(
            // The icon when the item is NOT selected (often outlined).
            icon: Icon(Icons.home_outlined),
            // The icon when the item IS selected (often filled).
            selectedIcon: Icon(Icons.home), // Filled icon for selected state
            // The text label displayed below the icon.
            label: 'Home',
          ),

          // 2. About Page Tab (Middle)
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
