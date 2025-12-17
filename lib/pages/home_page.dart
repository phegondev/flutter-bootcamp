import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_app/pages/contact_page.dart';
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
  late final List<Widget> _pages;

  //Controller used to read, write, and control the text entered into the "Name" TextField
  final TextEditingController _nameController = TextEditingController();
  // Controller used to read, write, and control the text entered into the "Email" TextField
  final TextEditingController _emailController = TextEditingController();

  String _selectedSex = "Male";
  String _selectedAgeRange = "10 - 20";

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _pages = [
      _buildHomeContent(), 
      const ContactPage(), 
      const ProfilePage()];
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

      body: _pages[_selectedIndex],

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

  SingleChildScrollView _buildHomeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // Displays a simple heading text at the top of the form
          const Text(
            'User Registration Form',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          // Adds vertical space between widgets
          const SizedBox(height: 20),

          // ---------------- NAME INPUT FIELD ----------------
          // TextField allows the user to type text
          TextField(
            // Controller is used to READ what the user types
            controller: _nameController,

            decoration: InputDecoration(
              // Text shown above the input field
              labelText: 'Name',

              // Adds a visible border around the field
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          // ---------------- EMAIL INPUT FIELD ----------------
          TextField(
            controller: _emailController,
            //Shows email-friendly keyboard on mobile devices
            keyboardType: TextInputType.emailAddress,

            decoration: InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          // ---------------- SEX LABEL ----------------
          const Text(
            'Sex',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          // ---------------- RADIO GROUP ----------------
          // RadioGroup controls the selected value for all radio buttons
          RadioGroup<String>(
            // The currently selected value in the group
            groupValue: _selectedSex,

            child: Column(
              // The radio buttons inside this group
              children: [
                RadioListTile(value: 'Male', title: Text('Male')),
                RadioListTile(value: 'Female', title: Text('Female')),
              ],
            ),

            // Called when the selected radio changes
            onChanged: (value) {
              setState(() {
                _selectedSex = value!;
                log(value);
              });
            },
          ),

          // ---------------- AGE RANGE DROPDOWN ----------------
          DropdownButtonFormField<String>(
            initialValue: _selectedAgeRange,

            // Decoration adds label and border to the dropdown
            decoration: InputDecoration(
              labelText: 'Age Range',
              border: OutlineInputBorder(),
            ),

            // List of selectable items in the dropdown
            items: [
              DropdownMenuItem(value: '10 - 20', child: Text('10 - 20')),
              DropdownMenuItem(value: '20 - 30', child: Text('20 - 30')),
              DropdownMenuItem(value: '30 - 40', child: Text('30 - 40')),
              DropdownMenuItem(value: '40 - 50', child: Text('40 - 50')),
              DropdownMenuItem(value: '50 - 100', child: Text('50 - 100')),
            ],

            onChanged: (value) {
              setState(() {
                _selectedAgeRange = value!;
                log(value);
              });
            },
          ),

          SizedBox(height: 32),

          // ---------------- SUBMIT BUTTON ----------------
          // SizedBox is used to give a fixed width or height to a widget
          SizedBox(
            width: double
                .infinity, //double.infinity makes the button stretch across the screen
            height: 50,

            child: ElevatedButton(
              onPressed: _submitForm,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple.shade400, //background color
                foregroundColor: Colors.white, //text color
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),

              child: Text(
                'Register', // Text displayed on the button
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- SUBMIT LOGIC ----------------
  void _submitForm() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();

    log("Name is: $name and emaul is $email ");

    // -------- VALIDATION --------
    if (name.isEmpty) {
      _showError('Name is required');
      return;
    }

    if (email.isEmpty) {
      _showError('Email is required');
      return;
    }

    if (!_isValidEmail(email)) {
      _showError('Email is required');
      return;
    }

    // -------- SUCCESS --------
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Success'),
          content: Text('$name and $email data submitted successfully!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                _clearForm();
              },
              child: Text('Ok'),
            ),
          ],
        );
      },
    );
  }

  // ---------------- CLEAR FORM ----------------
  void _clearForm() {
    setState(() {
      _nameController.clear();
      _emailController.clear();
      _selectedSex = 'Male';
      _selectedAgeRange = '10 - 20';
    });
  }

  // ---------------- EMAIL VALIDATION ----------------
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  // ---------------- ERROR DIALOG ----------------
  void _showError(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Error'),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Ok'),
            ),
          ],
        );
      },
    );
  }
}
