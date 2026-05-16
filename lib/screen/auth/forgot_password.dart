import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:global_app/screen/auth/reset_password_screen.dart';
import 'package:http/http.dart' as http;

import 'OtpVerifyScreen.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<ForgotPasswordScreen> {
  final TextEditingController emailController =
  TextEditingController();

  bool isLoading = false;

  static const String baseUrl =
      "http://148.113.213.115/countryapi";

  Future<void> forgotPassword() async {
    if (emailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter email"),
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final response = await http.post(
        Uri.parse("$baseUrl/auth/forgot-password"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "email": emailController.text.trim(),
        }),
      );

      final data = jsonDecode(response.body);

      setState(() => isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(data["message"]),
        ),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data["message"])),
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ResetPasswordScreen(
              email: emailController.text.trim(),
            ),
          ),
        );
      }
    } catch (e) {
      setState(() => isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              "https://images.unsplash.com/photo-1462331940025-496dfbfc7564",
              fit: BoxFit.cover,
            ),
          ),

          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.40),
            ),
          ),

          SafeArea(
            child: Center(
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 20),
                child: ClipRRect(
                  borderRadius:
                  BorderRadius.circular(25),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                        sigmaX: 10,
                        sigmaY: 10),
                    child: Container(
                      padding:
                      const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white
                            .withOpacity(0.08),
                        borderRadius:
                        BorderRadius.circular(
                            25),
                        border: Border.all(
                            color:
                            Colors.white24),
                      ),
                      child: Column(
                        mainAxisSize:
                        MainAxisSize.min,
                        children: [
                          const Text(
                            "Forgot Password",
                            style: TextStyle(
                              color:
                              Colors.white,
                              fontSize: 22,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),

                          const SizedBox(
                              height: 20),

                          _inputField(),

                          const SizedBox(
                              height: 25),

                          GestureDetector(
                            onTap: forgotPassword,
                            child: Container(
                              width:
                              double.infinity,
                              height: 50,
                              decoration:
                              BoxDecoration(
                                borderRadius:
                                BorderRadius
                                    .circular(
                                    30),
                                gradient:
                                const LinearGradient(
                                  colors: [
                                    Colors
                                        .blueAccent,
                                    Colors
                                        .lightBlue,
                                  ],
                                ),
                              ),
                              child: Center(
                                child: isLoading
                                    ? const CircularProgressIndicator(
                                  color: Colors
                                      .white,
                                )
                                    : const Text(
                                  "Send Reset Link",
                                  style:
                                  TextStyle(
                                    color: Colors
                                        .white,
                                    fontWeight:
                                    FontWeight
                                        .bold,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(
                              height: 15),

                          GestureDetector(
                            onTap: () =>
                                Navigator.pop(
                                    context),
                            child: const Text(
                              "Back to Login",
                              style: TextStyle(
                                  color: Colors
                                      .white70),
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
    );
  }

  Widget _inputField() {
    return TextField(
      controller: emailController,
      style:
      const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: "Email",
        hintStyle: const TextStyle(
            color: Colors.white70),
        prefixIcon: const Icon(
          Icons.email,
          color: Colors.white70,
        ),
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