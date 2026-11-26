import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_hive/core/constants/app_strings.dart';
import 'package:job_hive/core/constants/app_text_Style.dart';
import 'package:job_hive/core/routes/app_routes.dart';
import 'package:job_hive/features/auth/controllers/auth_controller.dart';
import 'package:job_hive/widgets/custom_elevated_button.dart';
import 'package:job_hive/widgets/custom_text_field.dart';

class SignUpView extends StatelessWidget {
  SignUpView({super.key});

  final AuthController controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.only(top: 70.h, left: 15.w, right: 15.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  AppStrings.createYourAccount,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                ),
                Text(
                  AppStrings.joinJobHiveAndGetMatchedWithRoles,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black.withValues(alpha: .5),
                  ),
                ),
                SizedBox(height: 20.h),
                Text('Name', style: AppTextStyle.filledName),
                CustomTextField(
                  icon: Icons.person_outline,
                  hintText: 'jhon doe',
                  controller: controller.nameController,
                ),

                SizedBox(height: 10.h),

                Text('Email', style: AppTextStyle.filledName),
                CustomTextField(
                  icon: Icons.mail_outline,
                  hintText: 'jhon@yopmail.com',
                  controller: controller.emailController,
                ),
                SizedBox(height: 10.h),

                Text('Password', style: AppTextStyle.filledName),
                CustomTextField(
                  icon: Icons.lock_outline,
                  hintText: "Jhon@123",
                  controller: controller.passwordController,
                  isPassword: true,
                ),
                SizedBox(height: 10.h),
                Text('Confirm Password', style: AppTextStyle.filledName),
                CustomTextField(
                  icon: Icons.lock_outline,
                  hintText: "jhon@123",
                  controller: controller.confirmPasswordController,
                  isPassword: true,
                ),
                SizedBox(height: 10.h),
                Row(
                  children: [
                    Transform.translate(
                      offset: const Offset(-15, 0),
                      child: Obx(() {
                        return Checkbox(
                          value: controller.isChecked.value,
                          onChanged: controller.toggle,
                          checkColor: Colors.blue,
                          side: BorderSide(width: 1, color: Colors.black),
                        );
                      }),
                    ),
                    Transform.translate(
                      offset: const Offset(-15, 0),
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                          children: [
                            TextSpan(text: "I accept "),
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: "terms",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.blue,
                                  ),
                                ),
                              ],
                            ),
                            TextSpan(children: [TextSpan(text: " & ")]),
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: "conditions",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.blue,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 40.h),
                customElevatedButton(
                  text: "Sign up",
                  onPressed: () {
                    controller.register();
                  },
                ),

                SizedBox(height: 20.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account?",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    InkWell(
                      onTap: () {
                        Get.toNamed(AppRoutes.loginView);
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
