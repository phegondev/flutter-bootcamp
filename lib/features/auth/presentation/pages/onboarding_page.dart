import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_manager/features/auth/presentation/pages/register_page.dart';

/// [OnboardingPage] is the very first screen a new user sees.
/// It introduces the app's value and sets a flag so they don't see it again.
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App Logo/Icon representation
            const Icon(Icons.task_alt, size: 100, color: Colors.blue),
            const SizedBox(height: 40),

            // Headline: Tells the user what the app is
            const Text(
              'Welcome to Task Manager',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // Sub-headline: Explains the benefit of using the app
            const Text(
              'Organize your tasks efficiently and boost your productivity',
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),

            // "Get Started" Button: The primary Call to Action (CTA)
            SizedBox(
              width: double.infinity, // Makes the button span the full width
              child: ElevatedButton(
                onPressed: () async {
                  // 1. PERSISTENCE: Open SharedPreferences to save the onboarding status
                  final prefs = await SharedPreferences.getInstance();

                  // 2. FLAG: Save a boolean value. Next time the app starts,
                  // our Main/Splash logic will see this 'true' and skip this page.
                  await prefs.setBool('has_seen_onboarding', true);

                  // 3. NAVIGATION: Move to the Login Page
                  // pushReplacement is used so the user cannot "Back" into the onboarding again.
                  if (context.mounted) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => RegisterPage()),
                    );
                  }
                },
                child: const Text('Get Started'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
