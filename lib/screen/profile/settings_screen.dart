import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:global_app/screen/profile/privacy_policy.dart';
import 'package:global_app/screen/profile/terms_screen.dart';
import 'package:global_app/widgets/app_background.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../main.dart';
import 'about_app.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notification = true;
  bool darkMode = true;
  bool autoPlay = false;

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      darkMode = prefs.getBool('darkMode') ?? true;
      notification = prefs.getBool('notification') ?? true;
    });
  }

  Future<void> saveDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', value);

    ///  GLOBAL THEME CHANGE


    setState(() {
      darkMode = value;
    });
  }
  @override
  void initState() {
    super.initState();
    loadSettings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.40),
              ),
            ),

            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [

                    /// Header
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
                          "About",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // _settingSwitch(
                    //   "Notifications",
                    //   Icons.notifications,
                    //   notification,
                    //       (val) {
                    //     setState(() => notification = val);
                    //   },
                    // ),

                    // _settingSwitch(
                    //   "Dark Mode",
                    //   Icons.dark_mode,
                    //   darkMode,
                    //       (val) {
                    //     saveDarkMode(val);
                    //   },
                    // ),

                    // _settingSwitch(
                    //   "Auto Play Videos",
                    //   Icons.play_circle_fill,
                    //   autoPlay,
                    //       (val) {
                    //     setState(() => autoPlay = val);
                    //   },
                    // ),

                    const SizedBox(height: 20),

                    _settingTile(
                      "Privacy Policy",
                      Icons.privacy_tip,
                          () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PrivacyPolicyScreen(),
                          ),
                        );
                      },
                    ),

                    _settingTile(
                      "Terms & Conditions",
                      Icons.description,
                          () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TermsScreen(),
                          ),
                        );
                      },
                    ),

                    _settingTile(
                      "About App",
                      Icons.info,
                          () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AboutScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _settingSwitch(
      String title,
      IconData icon,
      bool value,
      Function(bool) onChanged,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            height: 65,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.08),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white24),
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.white),
                const SizedBox(width: 15),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
                Switch(
                  value: value,
                  activeColor: Colors.blueAccent,
                  onChanged: onChanged,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _settingTile(
      String title,
      IconData icon,
      VoidCallback onTap,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white24),
              ),
              child: Row(
                children: [
                  Icon(icon, color: Colors.white),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white54,
                    size: 16,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}