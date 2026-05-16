import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:global_app/screen/auth/register_screen.dart';
import 'package:global_app/widgets/app_background.dart';

import '../../service/api_service.dart';
import '../../utils/language_helper.dart';
import '../home/home_screen.dart';
import 'forgot_password.dart';
import 'package:shared_preferences/shared_preferences.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;

  Future<void> _checkLogin() async {
    final prefs = await SharedPreferences.getInstance();

    final token = prefs.getString("token");
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (isLoggedIn && token != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen()),
      );
    }
  }

  Future<void> loginUser() async {
    if (emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Fill all fields"),
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    final result = await ApiService.login(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    print("FULL LOGIN RESPONSE: $result");

    setState(() => isLoading = false);

    if (result["success"] == true) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);

      await prefs.setString(
        "token",
        result["token"].toString().trim(),
      );


      print("LOGIN TOKEN RAW: [${result["token"]}]");
      print("LOGIN TOKEN LENGTH: ${result["token"].toString().length}");
      print(result["token"].runtimeType);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result["message"]),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: Stack(
          children: [

            /// 🌌 SAME BACKGROUND
            // Positioned.fill(
            //   child: Image.asset(
            //     "assets/earth/bg.jpg",
            //     fit: BoxFit.cover,
            //   ),
            // ),
            //
            // /// 🌑 DARK OVERLAY (SAME AS HOME)
            // Positioned.fill(
            //   child: Container(
            //     color: Colors.black.withOpacity(0.40),
            //   ),
            // ),
            //
            // /// 🔵 TOP BLUE LIGHT (SAME)
            // Positioned(
            //   top: 0,
            //   left: 0,
            //   right: 0,
            //   child: Container(
            //     height: 260,
            //     decoration: BoxDecoration(
            //       gradient: LinearGradient(
            //         colors: [
            //           Colors.blueAccent.withOpacity(0.3),
            //           Colors.transparent,
            //         ],
            //         begin: Alignment.topCenter,
            //         end: Alignment.bottomCenter,
            //       ),
            //     ),
            //   ),
            // ),
            //
            // /// 🌟 CENTER GLOW (SAME)
            // Positioned.fill(
            //   child: Center(
            //     child: Container(
            //       width: 300,
            //       height: 300,
            //       decoration: BoxDecoration(
            //         shape: BoxShape.circle,
            //         gradient: RadialGradient(
            //           colors: [
            //             Colors.blue.withOpacity(0.1),
            //             Colors.transparent,
            //           ],
            //         ),
            //       ),
            //     ),
            //   ),
            // ),
            //
            // /// 📱 LOGIN UI
            SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: Colors.white24),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            /// TITLE
                            Text(
                              getText('login'),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 20),

                            /// EMAIL
                            _inputField(
                              Icons.email,
                              getText('email'),
                              emailController,
                            ),
                            const SizedBox(height: 15),

                            /// PASSWORD
                            _inputField(
                              Icons.lock,
                              getText('password'),
                              passwordController,
                              isPassword: true,
                            ),
                            const SizedBox(height: 25),

                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const ForgotPasswordScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                getText('forgotPassword'),
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ),

                            SizedBox(height: 25,),

                            /// LOGIN BUTTON
                            GestureDetector(
                              onTap: loginUser,
                              child: Container(
                                width: double.infinity,
                                height: 50,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Colors.blueAccent,
                                      Colors.lightBlue,
                                    ],
                                  ),
                                ),
                                child: isLoading
                              ? const CircularProgressIndicator(
                              color: Colors.white,
                              )
                                    : Center(
                                      child: Text(
                                                                      getText('login'),
                                                            style: const TextStyle(
                                                              color: Colors.white,
                                                              fontWeight: FontWeight.bold,
                                                            ),
                                                          ),
                                    ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            /// SIGNUP TEXT
                             GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const RegisterScreen(),
                                  ),
                                );
                              },
                              child: const Text(
                                "Create new account",
                                style: TextStyle(color: Colors.white70),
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

  /// INPUT FIELD
  Widget _inputField(
      IconData icon,
      String hint,
      TextEditingController controller, {
        bool isPassword = false,
      }) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white70),
        prefixIcon: Icon(icon, color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}