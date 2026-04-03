import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zyromate_app/core/theme/app_colors.dart';
import 'package:zyromate_app/features/auth/screen/login_screen.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final mobileController = TextEditingController();
  final addressController = TextEditingController();
  final dobController = TextEditingController();
  final dojController = TextEditingController();
  final locationController = TextEditingController();

  // Validation error messages
  String? firstNameError;
  String? lastNameError;
  String? emailError;
  String? addressError;
  String? dobError;
  String? mobileError;
  String? locationError;
  String? dojError;
  String? passwordError;

  Future<void> _selectDate(
    BuildContext context,
    TextEditingController controller, {
    String? errorKey,
  }) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      controller.text = picked.toIso8601String().split('T')[0];
      setState(() {
        if (errorKey == 'dob') dobError = null;
        if (errorKey == 'doj') dojError = null;
      });
    }
  }

  bool _isValidEmail(String email) =>
      RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);

  bool _isValidMobile(String mobile) => RegExp(r'^\d{10,15}$').hasMatch(mobile);

  void _validate() {
    setState(() {
      firstNameError = firstNameController.text.trim().isEmpty
          ? 'First name is required'
          : null;

      lastNameError = lastNameController.text.trim().isEmpty
          ? 'Last name is required'
          : null;

      if (emailController.text.trim().isEmpty) {
        emailError = 'Email is required';
      } else if (!_isValidEmail(emailController.text.trim())) {
        emailError = 'Enter a valid email address';
      } else {
        emailError = null;
      }

      addressError =
          addressController.text.trim().isEmpty ? 'Address is required' : null;

      dobError = dobController.text.trim().isEmpty
          ? 'Date of birth is required'
          : null;

      if (mobileController.text.trim().isEmpty) {
        mobileError = 'Mobile number is required';
      } else if (!_isValidMobile(mobileController.text.trim())) {
        mobileError = 'Enter a valid mobile number (10–15 digits)';
      } else {
        mobileError = null;
      }

      locationError = locationController.text.trim().isEmpty
          ? 'Location is required'
          : null;

      dojError = dojController.text.trim().isEmpty
          ? 'Date of joining is required'
          : null;

      if (passwordController.text.isEmpty) {
        passwordError = 'Password is required';
      } else if (passwordController.text.length < 6) {
        passwordError = 'Minimum 6 characters required';
      } else {
        passwordError = null;
      }
    });
  }

  bool get _isValid =>
      firstNameError == null &&
      lastNameError == null &&
      emailError == null &&
      addressError == null &&
      dobError == null &&
      mobileError == null &&
      locationError == null &&
      dojError == null &&
      passwordError == null &&
      firstNameController.text.isNotEmpty &&
      lastNameController.text.isNotEmpty &&
      emailController.text.isNotEmpty &&
      addressController.text.isNotEmpty &&
      dobController.text.isNotEmpty &&
      mobileController.text.isNotEmpty &&
      locationController.text.isNotEmpty &&
      dojController.text.isNotEmpty &&
      passwordController.text.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is RegisterSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("✓ Registered Successfully")),
          );
          // Reset auth state to avoid immediate login success redirection.
          context.read<AuthBloc>().add(AuthReset());

          Future.delayed(const Duration(milliseconds: 500), () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => LoginScreen()),
            );
          });
        } else if (state is AuthFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: const Color(0xFFEAF2F1),
            appBar: AppBar(
              backgroundColor: const Color(0xFFEAF2F1),
              elevation: 0,
              leading: const BackButton(color: Colors.black),
              title: const Text(
                "Create Account",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: CircleAvatar(
                      backgroundColor: Colors.grey.shade800,
                      radius: 18,
                      child: Image.asset(
                        'assets/image/profile.png',
                        height: 40,
                      )),
                ),
              ],
            ),
            body: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.04,
                      vertical: 10,
                    ),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _field(
                            label: "First Name",
                            hint: "Enter First Name",
                            controller: firstNameController,
                            error: firstNameError,
                            onChanged: (_) =>
                                setState(() => firstNameError = null),
                          ),
                          _field(
                            label: "Last Name",
                            hint: "Enter Last Name",
                            controller: lastNameController,
                            error: lastNameError,
                            onChanged: (_) =>
                                setState(() => lastNameError = null),
                          ),
                          _field(
                            label: "Email",
                            hint: "Enter Email",
                            controller: emailController,
                            error: emailError,
                            keyboardType: TextInputType.emailAddress,
                            onChanged: (_) => setState(() => emailError = null),
                          ),
                          _field(
                            label: "Address",
                            hint: "Enter Address",
                            controller: addressController,
                            error: addressError,
                            onChanged: (_) =>
                                setState(() => addressError = null),
                          ),
                          _dateField(
                            label: "DOB",
                            hint: "Enter DOB",
                            controller: dobController,
                            error: dobError,
                            onTap: () => _selectDate(
                              context,
                              dobController,
                              errorKey: 'dob',
                            ),
                          ),
                          _field(
                            label: "Mobile Number",
                            hint: "Enter Number",
                            controller: mobileController,
                            error: mobileError,
                            keyboardType: TextInputType.phone,
                            onChanged: (_) =>
                                setState(() => mobileError = null),
                          ),
                          _field(
                            label: "Location",
                            hint: "Enter Location",
                            controller: locationController,
                            error: locationError,
                            onChanged: (_) =>
                                setState(() => locationError = null),
                          ),
                          _dateField(
                            label: "DOJ",
                            hint: "Enter Date Of Joining",
                            controller: dojController,
                            error: dojError,
                            onTap: () => _selectDate(
                              context,
                              dojController,
                              errorKey: 'doj',
                            ),
                          ),
                          _field(
                            label: "Password",
                            hint: "Enter Password",
                            controller: passwordController,
                            error: passwordError,
                            obscure: true,
                            onChanged: (_) =>
                                setState(() => passwordError = null),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    size.width * 0.04,
                    8,
                    size.width * 0.04,
                    24,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0F3D2E),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: state is AuthLoading
                          ? null
                          : () {
                              _validate();
                              if (!_isValid) return;
                              context.read<AuthBloc>().add(
                                    RegisterEvent(
                                      firstName:
                                          firstNameController.text.trim(),
                                      lastName: lastNameController.text.trim(),
                                      email: emailController.text.trim(),
                                      password: passwordController.text,
                                      mobile: mobileController.text.trim(),
                                      address: addressController.text.trim(),
                                      dob: dobController.text,
                                      doj: dojController.text,
                                      location: locationController.text.trim(),
                                    ),
                                  );
                            },
                      child: state is AuthLoading
                          ? CircularProgressIndicator(color: AppColors.white)
                          : Text(
                              "Save",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppColors.white,
                              ),
                            ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── Outlined text field with label above ──
  Widget _field({
    required String label,
    required String hint,
    required TextEditingController controller,
    String? error,
    bool obscure = false,
    TextInputType keyboardType = TextInputType.text,
    ValueChanged<String>? onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 5),
          TextField(
            controller: controller,
            obscureText: obscure,
            keyboardType: keyboardType,
            onChanged: onChanged,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade200,
              ),
              errorText: error,
              errorStyle: const TextStyle(fontSize: 11),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 11,
              ),
              filled: true,
              fillColor: AppColors.white,
              // Normal border — thin light grey outline
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: error != null
                      ? Colors.red.shade400
                      : Colors.grey.shade200,
                  width: 1.0,
                ),
              ),
              // Focused — green outline
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(
                  color: Color(0xFF0F3D2E),
                  width: 1.4,
                ),
              ),
              // Error state
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(color: Colors.red.shade400, width: 1.0),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(color: Colors.red.shade600, width: 1.4),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Outlined date field with calendar icon ──
  Widget _dateField({
    required String label,
    required String hint,
    required TextEditingController controller,
    String? error,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 5),
          TextField(
            controller: controller,
            readOnly: true,
            onTap: onTap,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade200,
              ),
              errorText: error,
              errorStyle: const TextStyle(fontSize: 11),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 11,
              ),
              filled: true,
              fillColor: AppColors.white,
              suffixIcon: GestureDetector(
                onTap: onTap,
                child: Icon(
                  Icons.calendar_today_outlined,
                  size: 16,
                  color: Colors.grey.shade200,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(
                  color: error != null
                      ? Colors.red.shade400
                      : Colors.grey.shade200,
                  width: 1.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(
                  color: Color(0xFF0F3D2E),
                  width: 1.4,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(color: Colors.red.shade400, width: 1.0),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(color: Colors.red.shade600, width: 1.4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
