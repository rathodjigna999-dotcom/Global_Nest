import 'dart:ui';
import 'package:flutter/material.dart';
import '../../widgets/app_background.dart';

class LanguageFactsScreen extends StatelessWidget {
  const LanguageFactsScreen({super.key});

  final List<Map<String, String>> languages = const [
    {
      "name": "English",
      "native": "English",
      "countries": "USA, UK, Canada",
      "speakers": "1.5B+",
      "script": "Latin"
    },
    {
      "name": "Gujarati",
      "native": "ગુજરાતી",
      "countries": "India",
      "speakers": "55M+",
      "script": "Gujarati"
    },
    {
      "name": "Hindi",
      "native": "हिन्दी",
      "countries": "India",
      "speakers": "600M+",
      "script": "Devanagari"
    },
    {
      "name": "Japanese",
      "native": "日本語",
      "countries": "Japan",
      "speakers": "125M+",
      "script": "Kanji"
    },
    {
      "name": "Arabic",
      "native": "العربية",
      "countries": "UAE, Saudi",
      "speakers": "400M+",
      "script": "Arabic"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back,
                          color: Colors.white),
                    ),
                    const Text(
                      "Language Facts",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),
              ),

              Expanded(
                child: ListView.builder(
                  itemCount: languages.length,
                  itemBuilder: (context, index) {
                    final lang = languages[index];

                    return Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(20),
                        border:
                        Border.all(color: Colors.white24),
                      ),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            lang["name"]!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Native: ${lang["native"]}",
                            style: const TextStyle(
                                color: Colors.white70),
                          ),
                          Text(
                            "Countries: ${lang["countries"]}",
                            style: const TextStyle(
                                color: Colors.white70),
                          ),
                          Text(
                            "Speakers: ${lang["speakers"]}",
                            style: const TextStyle(
                                color: Colors.white70),
                          ),
                          Text(
                            "Script: ${lang["script"]}",
                            style: const TextStyle(
                                color: Colors.white70),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}