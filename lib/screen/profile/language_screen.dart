import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:global_app/widgets/app_background.dart';

import '../../main.dart';


class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  late String selectedLanguage;

  final List<String> languages = [
    "English",
    "ગુજરાતી",
    "हिन्दी",
    "தமிழ்",
    "বাংলা",
  ];

  @override
  void initState() {
    super.initState();

    final code = languageController.locale.languageCode;

    if (code == 'gu') {
      selectedLanguage = "ગુજરાતી";
    } else if (code == 'hi') {
      selectedLanguage = "हिन्दी";
    } else {
      selectedLanguage = "English";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [

                /// Header
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back,
                          color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      "Language",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                /// Language List
                Expanded(
                  child: ListView.builder(
                    itemCount: languages.length,
                    itemBuilder: (context, index) {
                      final lang = languages[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(
                                sigmaX: 10, sigmaY: 10),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: Colors.white24),
                              ),
                              child: RadioListTile(
                                value: lang,
                                groupValue: selectedLanguage,
                                activeColor: Colors.blueAccent,
                                title: Text(
                                  lang,
                                  style: const TextStyle(
                                      color: Colors.white),
                                ),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedLanguage = value!;
                                    });

                                    languageController.changeLanguage(
                                      value == "English"
                                          ? 'en'
                                          : value == "ગુજરાતી"
                                          ? 'gu'
                                          : 'hi',
                                    );

                                    Navigator.pop(context);
                                  }
                              ),
                            ),
                          ),
                        ),
                      );
                    },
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