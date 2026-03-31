import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final mobileController = TextEditingController();
  final addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
        backgroundColor: const Color.fromRGBO(241, 247, 247, 100),
        appBar: AppBar(
          leading: const BackButton(
            color: Colors.black,
          ),
          title: const Text(
            "Create Account",
            style: TextStyle(
                fontFamily: 'Inter', fontSize: 18, fontWeight: FontWeight.w900),
          ),
          actions: [
            Image.asset(
              'assets/image/profile.png',
              height: 40,
            )
          ],
          backgroundColor: const Color.fromRGBO(241, 247, 247, 100),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.08,
              ),
              child: Column(
                children: [
                  SizedBox(height: size.height * 0.03),

                  /// FIRST NAME
                  _buildField(firstNameController, "First Name"),

                  const SizedBox(height: 12),

                  /// LAST NAME
                  _buildField(lastNameController, "Last Name"),

                  const SizedBox(height: 12),

                  /// EMAIL
                  _buildField(emailController, "Email"),

                  const SizedBox(height: 12),

                  /// MOBILE
                  _buildField(mobileController, "Mobile Number"),

                  const SizedBox(height: 12),

                  /// PASSWORD
                  _buildField(passwordController, "Password", obscure: true),

                  const SizedBox(height: 12),

                  /// ADDRESS
                  _buildField(addressController, "Address"),

                  SizedBox(height: size.height * 0.04),

                  /// REGISTER BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0F3D2E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(26),
                        ),
                      ),
                      onPressed: () {
                        if (firstNameController.text.isEmpty ||
                            lastNameController.text.isEmpty ||
                            emailController.text.isEmpty ||
                            passwordController.text.isEmpty ||
                            mobileController.text.isEmpty ||
                            addressController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Fill all fields"),
                            ),
                          );
                          return;
                        }

                        // Show success and go back
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text("✓ Registered Successfully")),
                        );
                        Future.delayed(const Duration(milliseconds: 500), () {
                          Navigator.pop(context);
                        });
                      },
                      child: const Text("Register"),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ));
  }

  /// 🔹 REUSABLE FIELD
  Widget _buildField(TextEditingController controller, String hint,
      {bool obscure = false}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.grey.shade100,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
