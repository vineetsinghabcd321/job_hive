import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_hive/core/routes/app_routes.dart';
import 'package:job_hive/features/auth/repositories/auth_repository.dart';
import 'package:job_hive/features/auth/validators/auth_validator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  final AuthRepository repository;

  AuthController({required this.repository});
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final isChecked = false.obs;
  final String _loginKey = 'isLoggedIn';

  void toggle(bool? value) {
    isChecked.value = value!;
  }

  Future<void> login() async {
    final error = AuthValidator.validateLogin(
      emailController.text,
      passwordController.text,
    );
    if (error != null) {
      Get.snackbar('Error', error);
      return;
    }
    final uid = FirebaseAuth.instance.currentUser?.uid;
    print(uid);

    try {
      final response = await repository.login(
        emailController.text.trim(),
        passwordController.text,
      );
      if (response.user != null) {
        // Login successful → Save session
        await saveSession();

        Get.snackbar("Success", "Login Successful");

        // Then navigate to Home
        Get.offAllNamed(AppRoutes.mainBottonNav);
      }
    } on FirebaseAuthException catch (e) {
      final message = switch (e.code) {
        'wrong-password' => 'Your password is not correct',
        'invalid-credential' => 'Email or password is not correct',
        'user-not-found' => 'No account found for this email',
        'too-many-requests' =>
          'Too many login attempts. Please try again later.',
        _ => 'Login failed. Please try again.',
      };
      Get.snackbar('Error', message);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> register() async {
    final error = AuthValidator.validateSignUp(
      name: nameController.text,
      email: emailController.text,
      password: passwordController.text,
      confirmPassword: confirmPasswordController.text,
      acceptedTerms: isChecked.value,
    );
    if (error != null) {
      Get.snackbar('Error', error);
      return;
    }

    try {
      await repository.register(
        nameController.text.trim(),
        emailController.text.trim(),
        passwordController.text,
        confirmPasswordController.text,
      );
      nameController.clear();
      emailController.clear();
      passwordController.clear();
      confirmPasswordController.clear();
      isChecked.value = false;
      Get.offNamed(AppRoutes.loginView);
      Get.snackbar(
        'Success',
        'Account Created Successfully',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar("error", e.toString());
    }
  }

  Future<void> saveSession() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loginKey, true);
  }

  Future<bool> getSession() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_loginKey) ?? false;
  }

  Future<void> clearSession() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_loginKey);
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
