import 'package:flutter/material.dart';
import 'package:global_app/widgets/app_background.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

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
                      onPressed: ()=> Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back,color: Colors.white),
                    ),
                    const Text(
                      "About App",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 40),

                const Icon(
                  Icons.public,
                  size: 80,
                  color: Colors.blueAccent,
                ),

                const SizedBox(height: 20),

                const Text(
                  "GlobeNest",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Version 1.0.0",
                  style: TextStyle(color: Colors.white70),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Explore countries, weather, currency, language, and world news in one app.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}