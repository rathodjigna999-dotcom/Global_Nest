import 'dart:io';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../service/api_service.dart';
import '../../widgets/app_background.dart';

class EditProfileScreen extends StatefulWidget {
  final String name;
  final String email;
  final String image;

  const EditProfileScreen({
    super.key,
    required this.name,
    required this.email,
    required this.image,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController bioController;

  File? _image;
  final picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    emailController = TextEditingController(text: widget.email);
    bioController = TextEditingController();
  }

  /// 📸 Pick Image
  Future<void> pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        _image = File(picked.path);
      });
    }
  }

  /// 💾 Save
  Future<void> saveProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");

    if (token == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login again")),
      );
      return;
    }

    final result = await ApiService.updateProfile(
      token: token,
      name: nameController.text.trim(),
      bio: bioController.text.trim(),
      image: _image,
    );

    if (result["success"] == true) {
      final user = result["user"];

      await prefs.setString("profile_name", user["name"] ?? "");
      await prefs.setString("profile_email", user["email"] ?? "");
      await prefs.setString(
        "profile_image",
        user["profile_picture"] ?? "",
      );

      Navigator.pop(context, {
        "name": user["name"] ?? "",
        "email": user["email"] ?? "",
        "image": user["profile_picture"] ?? "",
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result["message"])),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      resizeToAvoidBottomInset: true,
      body: AppBackground(
        child: Stack(
          children: [

            /// 📱 CONTENT (LOGIN STYLE)
            SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height,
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
                              mainAxisSize: MainAxisSize.min, // 🔥 IMPORTANT
                              children: [

                                /// 🔙 BACK
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: IconButton(
                                    onPressed: () => Navigator.pop(context),
                                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                                  ),
                                ),

                                const SizedBox(height: 10),

                                /// TITLE
                                const Text(
                                  "Edit Profile",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 20),

                                /// PROFILE IMAGE
                                GestureDetector(
                                  onTap: pickImage,
                                  child: Stack(
                                    children: [
                                      CircleAvatar(
                                        radius: 50,
                                        backgroundColor: Colors.blueAccent,
                                        backgroundImage: _image != null
                                            ? FileImage(_image!)
                                            : widget.image.isNotEmpty
                                            ? (widget.image.startsWith("http")
                                            ? NetworkImage(widget.image)
                                            : FileImage(File(widget.image))) as ImageProvider
                                            : null,
                                        child: (_image == null && widget.image.isEmpty)
                                            ? const Icon(Icons.person,
                                            size: 50,
                                            color: Colors.white)
                                            : null,
                                      ),
                                      Positioned(
                                        bottom: 0,
                                        right: 0,
                                        child: Container(
                                          padding: const EdgeInsets.all(6),
                                          decoration: const BoxDecoration(
                                            color: Colors.blueAccent,
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(Icons.edit,
                                              size: 18, color: Colors.white),
                                        ),
                                      )
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 20),

                                /// NAME
                                _inputField(Icons.person, "Name", controller: nameController),

                                const SizedBox(height: 15),

                                /// EMAIL
                                _inputField(Icons.email, "Email", controller: emailController),

                                const SizedBox(height: 15),

                                _inputField(
                                  Icons.info,
                                  "Bio",
                                  controller: bioController,
                                ),
                                const SizedBox(height: 25),



                                /// SAVE BUTTON
                                GestureDetector(
                                  onTap: saveProfile,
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
                                    child: const Center(
                                      child: Text(
                                        "Save Changes",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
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
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 INPUT FIELD (same as login)
  Widget _inputField(IconData icon, String hint,
      {bool isPassword = false, required TextEditingController controller}) {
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