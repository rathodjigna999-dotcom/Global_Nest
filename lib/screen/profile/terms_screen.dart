import 'package:flutter/material.dart';
import 'package:global_app/widgets/app_background.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      "Terms & Conditions",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      '''
Welcome to GlobeNest.

1. App Usage
This app is for informational and educational purposes.

2. Data Accuracy
Country, weather, and news data are fetched from external APIs and may vary.

3. User Responsibility
Users are responsible for how they use app information.

4. Account Security
Keep your login credentials secure.

5. Updates
Features and content may change without notice.

6. Acceptance
By using GlobeNest, you agree to these terms.
                      ''',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                        height: 1.7,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}