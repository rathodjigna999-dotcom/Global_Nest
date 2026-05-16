import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../service/api_service.dart';
import '../../widgets/app_background.dart';
import '../auth/login_screen.dart';
import 'change_password.dart';
import 'edit_profile.dart';
import 'language_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = '';
  String email = '';
  String image = '';

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();

    /// Load local saved data first
    setState(() {
      name = prefs.getString("profile_name") ?? "";
      email = prefs.getString("profile_email") ?? "";
      image = prefs.getString("profile_image") ?? "";
    });

    final token = prefs.getString("auth_token");

    if (token == null || token.isEmpty) return;

    final result = await ApiService.getProfile(token);

    if (result["success"] == true) {
      final user = result["user"];

      setState(() {
        if (name.isEmpty) {
          name = user["name"] ?? "";
        }

        if (email.isEmpty) {
          email = user["email"] ?? "";
        }

        if ((user["profile_picture"] ?? "").isNotEmpty) {
          image = user["profile_picture"];
        }
      });

      await prefs.setString("profile_name", name);
      await prefs.setString("profile_email", email);
      await prefs.setString("profile_image", image);
    }
  }

  Future<void> logoutUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
    );
  }

  Future<void> updateLocalProfile({
    required String newName,
    required String newEmail,
    required String newImage,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("profile_name", newName);
    await prefs.setString("profile_email", newEmail);
    await prefs.setString("profile_image", newImage);

    setState(() {
      name = newName;
      email = newEmail;
      image = newImage;
    });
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
                const SizedBox(height: 20),

                CircleAvatar(
                  radius: 55,
                  backgroundColor: Colors.blueAccent,
                  backgroundImage: image.isNotEmpty
                      ? (image.startsWith("http")
                      ? NetworkImage(image)
                      : FileImage(File(image)) as ImageProvider)
                      : null,
                  child: image.isEmpty
                      ? const Icon(Icons.person,
                      size: 50, color: Colors.white)
                      : null,
                ),

                const SizedBox(height: 15),

                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  email,
                  style: const TextStyle(color: Colors.white70),
                ),

                const SizedBox(height: 30),

                _menuItem(
                  Icons.person,
                  "Edit Profile",
                      () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditProfileScreen(
                          name: name,
                          email: email,
                          image: image,
                        ),
                      ),
                    );

                    if (result != null) {
                      await updateLocalProfile(
                        newName: result['name'],
                        newEmail: result['email'],
                        newImage: result['image'],
                      );
                    }
                  },
                ),

                _menuItem(
                  Icons.language,
                  "Language",
                      () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LanguageScreen(),
                      ),
                    );
                  },
                ),

                _menuItem(
                  Icons.settings,
                  "Settings",
                      () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SettingsScreen(),
                      ),
                    );
                  },
                ),

                _menuItem(
                  Icons.lock,
                  "Change Password",
                      () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                        const ChangePasswordScreen(),
                      ),
                    );
                  },
                ),

                _menuItem(
                  Icons.logout,
                  "Logout",
                  logoutUser,
                  isDanger: true,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuItem(
      IconData icon,
      String title,
      VoidCallback onTap, {
        bool isDanger = false,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: GestureDetector(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 10,
              sigmaY: 10,
            ),
            child: Container(
              height: 55,
              padding:
              const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white24),
              ),
              child: Row(
                children: [
                  Icon(icon,
                      color: isDanger
                          ? Colors.red
                          : Colors.white),
                  const SizedBox(width: 15),
                  Text(
                    title,
                    style: TextStyle(
                      color: isDanger
                          ? Colors.red
                          : Colors.white,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.white54,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}