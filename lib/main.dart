import 'package:flutter/material.dart';
import 'package:flutter_app/widgets/my_card_widget.dart';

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
              color: Colors.lightGreen,
              elevation: 1.0,
              title: 'Card 2: Priority Alert',
              subtitle:
                  'Standard shadow (elevation 4.0) for main content blocks.',
              icon: Icons.priority_high,
            ),

            SizedBox(height: 10),

            MyCardWidget(
              color: Colors.orange,
              elevation: 1.0,
              title: 'Card 3: Setting Icon',
              subtitle:
                  'Standard shadow (elevation 4.0) for main content blocks.',
              icon: Icons.settings_applications,
            ),

            SizedBox(height: 10),

            MyCardWidget(
              color: Colors.grey,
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
