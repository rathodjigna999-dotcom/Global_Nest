import 'package:flutter/material.dart';
import 'package:global_app/widgets/app_background.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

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
                      icon: const Icon(Icons.arrow_back,color: Colors.white),
                    ),
                    const Text(
                      "Privacy Policy",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 20),
                const Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      '''
GlobeNest respects your privacy.

• We do not sell your data
• Login info is securely stored
• Favorites are linked to your account
• Location is used only for weather/travel features
                      ''',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}