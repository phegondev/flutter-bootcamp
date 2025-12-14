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

  Widget _myBox(Color color, double width) {
    return Container(
      width: width,
      height: 40,
      color: color,
      margin: EdgeInsets.symmetric(vertical: 5),
    );
  }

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



      body: Center(
        child: Container(
        
        //if you comment out the width and heigth it will by default take the width and heigth of the child element
        //in this case the ROW
          width: 300,
          height: 300,
        
          decoration: BoxDecoration(
            border: Border.all(color: Colors.teal, width: 3),
            borderRadius: BorderRadius.circular(10),
            color: Colors.teal.shade50,
          ),
        
        // A Row arranges its children horizontally (from left to right), horizontal staclking.
          child: Row(

            mainAxisAlignment: MainAxisAlignment.spaceBetween, //arranges items from left to right
            crossAxisAlignment: CrossAxisAlignment.center,////arranges items from top to bottom
          
            children: [
              //Expanded Must Fill ALl Availabnle Space and forced the child elememnt to grow. use when you want the widget to fill the available space
              //Extended May not fill and doesn't force the child element to grow. use when you want the widget to grow only if space is availabe
              // This box will take up remaining space
              Expanded(child: _myBox(Colors.red.shade400, 50)),
              Expanded(child: _myBox(Colors.orange.shade400, 60)),
              Expanded(child: _myBox(Colors.yellow.shade400, 30)),
              
            ],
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
