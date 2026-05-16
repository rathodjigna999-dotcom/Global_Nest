import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../widgets/app_background.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState
    extends State<ChangePasswordScreen> {
  final oldPassController =
  TextEditingController();
  final newPassController =
  TextEditingController();
  final confirmPassController =
  TextEditingController();

  bool hideOld = true;
  bool hideNew = true;
  bool hideConfirm = true;
  bool isLoading = false;

  static const String baseUrl =
      "http://148.113.213.115/countryapi";

  Future<void> changePassword() async {
    if (oldPassController.text.isEmpty ||
        newPassController.text.isEmpty ||
        confirmPassController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Fill all fields"),
        ),
      );
      return;
    }

    if (newPassController.text !=
        confirmPassController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
          Text("Passwords do not match"),
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final prefs =
      await SharedPreferences.getInstance();

      final token = prefs.getString("token");

      if (token == null) {
        setState(() => isLoading = false);

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content:
            Text("Please login again"),
          ),
        );
        return;
      }

      final response = await http.post(
        Uri.parse(
            "$baseUrl/auth/change-password"),
        headers: {
          "Content-Type":
          "application/json",
          "Authorization":
          "Bearer $token",
        },
        body: jsonEncode({
          "currentPassword":
          oldPassController.text.trim(),
          "newPassword":
          newPassController.text.trim(),
        }),
      );

      final data =
      jsonDecode(response.body);

      setState(() => isLoading = false);

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content:
          Text(data["message"]),
        ),
      );

      if (data["success"] == true) {
        Navigator.pop(context);
      }
    } catch (e) {
      setState(() => isLoading = false);

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(content: Text("$e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.40),
              ),
            ),

            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: 12,
                        sigmaY: 12,
                      ),
                      child: Container(
                        width: double.infinity,
                        constraints: const BoxConstraints(
                          maxWidth: 420,
                        ),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: Colors.white24),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            /// Back Button
                            Align(
                              alignment: Alignment.centerLeft,
                              child: IconButton(
                                onPressed: () => Navigator.pop(context),
                                icon: const Icon(
                                  Icons.arrow_back_ios,
                                  color: Colors.white,
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Icon(
                              Icons.lock_reset,
                              color: Colors.blueAccent,
                              size: 55,
                            ),

                            const SizedBox(height: 15),

                            const Text(
                              "Change Password",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            const Text(
                              "Secure your GlobeNest account",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),

                            const SizedBox(height: 30),

                            _inputField(
                              Icons.lock,
                              "Current Password",
                              controller: oldPassController,
                              isPassword: true,
                              isHidden: hideOld,
                              toggle: () =>
                                  setState(() => hideOld = !hideOld),
                            ),

                            const SizedBox(height: 16),

                            _inputField(
                              Icons.lock_outline,
                              "New Password",
                              controller: newPassController,
                              isPassword: true,
                              isHidden: hideNew,
                              toggle: () =>
                                  setState(() => hideNew = !hideNew),
                            ),

                            const SizedBox(height: 16),

                            _inputField(
                              Icons.lock_reset,
                              "Confirm Password",
                              controller: confirmPassController,
                              isPassword: true,
                              isHidden: hideConfirm,
                              toggle: () => setState(
                                      () => hideConfirm = !hideConfirm),
                            ),

                            const SizedBox(height: 28),

                            GestureDetector(
                              onTap: isLoading ? null : changePassword,
                              child: Container(
                                width: double.infinity,
                                height: 55,
                                decoration: BoxDecoration(
                                  borderRadius:
                                  BorderRadius.circular(30),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Colors.blueAccent,
                                      Colors.lightBlue,
                                    ],
                                  ),
                                ),
                                child: Center(
                                  child: isLoading
                                      ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                      : const Text(
                                    "Update Password",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight:
                                      FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _inputField(
      IconData icon,
      String hint, {
        required TextEditingController
        controller,
        bool isPassword = false,
        bool isHidden = true,
        required VoidCallback toggle,
      }) {
    return TextField(
      controller: controller,
      obscureText:
      isPassword ? isHidden : false,
      style:
      const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
            color: Colors.white70),
        prefixIcon:
        Icon(icon, color: Colors.white70),
        suffixIcon: isPassword
            ? IconButton(
          icon: Icon(
            isHidden
                ? Icons.visibility
                : Icons
                .visibility_off,
            color:
            Colors.white70,
          ),
          onPressed: toggle,
        )
            : null,
        filled: true,
        fillColor:
        Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}