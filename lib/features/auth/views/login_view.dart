import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_hive/core/constants/app_strings.dart';
import 'package:job_hive/core/constants/app_text_style.dart';
import 'package:job_hive/core/routes/app_routes.dart';
import 'package:job_hive/features/auth/controllers/auth_controller.dart';
import 'package:job_hive/widgets/custom_elevated_button.dart';
import 'package:job_hive/widgets/custom_text_field.dart';
import 'package:job_hive/widgets/custom_widget_text.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});

  final controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                AppStrings.welcomeBack,
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.w800,
                  color: Colors.black,
                ),
              ),
              CustomWidgetText(text: AppStrings.loginToContinueYourJobSearch),
              SizedBox(height: 20.h),
              Text('Email', style: AppTextStyle.filledName),
              SizedBox(height: 2.h),
              CustomTextField(
                icon: Icons.mail_outline,
                hintText: "jhon@mail.com",
                controller: controller.emailController,
              ),
              SizedBox(height: 10.h),
              Text('Password', style: AppTextStyle.filledName),
              SizedBox(height: 2.h),
              CustomTextField(
                icon: Icons.lock_outlined,
                hintText: "Jhon@123",
                controller: controller.passwordController,
                isPassword: true,
              ),
              SizedBox(height: 10.h),

              Align(
                alignment: Alignment.topRight,
                child: CustomWidgetText(
                  text: "Forget Password",
                  color: Colors.blue,
                  size: 16,
                  fontWeight: FontWeight.w600,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 20.h),
              customElevatedButton(
                text: "Login",
                onPressed: () {
                  controller.login();
                  print("Login button pressed");
                },
              ),
              SizedBox(height: 20.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 10.w),

                  InkWell(
                    onTap: () {
                      Get.toNamed(AppRoutes.signUpView);
                    },
                    child: Center(
                      child: Text(
                        "Sign up",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.blueGrey.shade100)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: Text(
                      'or continue with',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.blueGrey.shade500,
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: Colors.blueGrey.shade100)),
                ],
              ),
              SizedBox(height: 18.h),
              customElevatedButton(
                text: 'Continue with Google',
                onPressed: null,
                color: Colors.white,
                textColor: Colors.black87,
                radius: 22.r,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
