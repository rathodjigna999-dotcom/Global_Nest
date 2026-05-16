import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../widgets/app_background.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String email;

  const ResetPasswordScreen({
    super.key,
    required this.email,
  });

  @override
  State<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState
    extends State<ResetPasswordScreen> {
  final otpController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController =
  TextEditingController();

  bool isLoading = false;

  static const String baseUrl =
      "http://148.113.213.115/countryapi";

  Future<void> resetPassword() async {
    if (otpController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty ||
        confirmPasswordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Fill all fields"),
        ),
      );
      return;
    }

    if (passwordController.text.trim() !=
        confirmPasswordController.text.trim()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Passwords do not match"),
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final response = await http.post(
        Uri.parse("$baseUrl/auth/reset-password"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "email": widget.email,
          "otp": otpController.text.trim(),
          "password":
          passwordController.text.trim(),
        }),
      );

      final data = jsonDecode(response.body);

      setState(() => isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data["message"])),
      );

      if (response.statusCode == 200 &&
          data["success"] == true) {
        Navigator.popUntil(
          context,
              (route) => route.isFirst,
        );
      }
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  Widget inputField(
      TextEditingController controller,
      String hint, {
        bool obscure = false,
        IconData? icon,
      }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style:
      const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          color: Colors.white70,
        ),
        prefixIcon: Icon(
          icon,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.45),
              ),
            ),

            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 260,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.blueAccent
                          .withOpacity(0.30),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            Positioned.fill(
              child: Center(
                child: Container(
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.blue
                            .withOpacity(0.10),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),

            SafeArea(
              child: Center(
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  child: ClipRRect(
                    borderRadius:
                    BorderRadius.circular(
                        25),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: 10,
                        sigmaY: 10,
                      ),
                      child: Container(
                        padding:
                        const EdgeInsets.all(
                            22),
                        decoration:
                        BoxDecoration(
                          color: Colors.white
                              .withOpacity(
                              0.08),
                          borderRadius:
                          BorderRadius
                              .circular(25),
                          border: Border.all(
                            color:
                            Colors.white24,
                          ),
                        ),
                        child: Column(
                          mainAxisSize:
                          MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.lock_reset,
                              color: Colors
                                  .lightBlueAccent,
                              size: 60,
                            ),

                            const SizedBox(
                                height: 15),

                            const Text(
                              "Reset Password",
                              style:
                              TextStyle(
                                color:
                                Colors.white,
                                fontSize: 24,
                                fontWeight:
                                FontWeight
                                    .bold,
                              ),
                            ),

                            const SizedBox(
                                height: 10),

                            Text(
                              widget.email,
                              textAlign:
                              TextAlign.center,
                              style:
                              const TextStyle(
                                color: Colors
                                    .white70,
                              ),
                            ),

                            const SizedBox(
                                height: 25),

                            inputField(
                              otpController,
                              "Enter OTP",
                              icon:
                              Icons.password,
                            ),

                            const SizedBox(
                                height: 15),

                            inputField(
                              passwordController,
                              "New Password",
                              obscure: true,
                              icon:
                              Icons.lock,
                            ),

                            const SizedBox(
                                height: 15),

                            inputField(
                              confirmPasswordController,
                              "Confirm Password",
                              obscure: true,
                              icon:
                              Icons.lock_outline,
                            ),

                            const SizedBox(
                                height: 25),

                            GestureDetector(
                              onTap: isLoading
                                  ? null
                                  : resetPassword,
                              child:
                              Container(
                                width: double
                                    .infinity,
                                height: 50,
                                decoration:
                                BoxDecoration(
                                  borderRadius:
                                  BorderRadius.circular(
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
                                    color: Colors.white,
                                  )
                                      : const Text(
                                    "Reset Password",
                                    style:
                                    TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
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
                              child:
                              const Text(
                                "Back",
                                style:
                                TextStyle(
                                  color: Colors
                                      .white70,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}