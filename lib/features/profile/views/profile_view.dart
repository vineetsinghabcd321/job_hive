import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_hive/core/routes/app_routes.dart';
import 'package:job_hive/features/auth/controllers/auth_controller.dart';
import 'package:job_hive/features/profile/widgets/custom_bottom_sheet.dart';
import 'package:job_hive/features/profile/widgets/profile_photo.dart';
import 'package:job_hive/features/profile/widgets/resume_upload_card.dart';
import 'package:job_hive/features/profile/widgets/skills_empty_card.dart';
import 'package:job_hive/widgets/settings_view.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(top: 40.h, left: 12.w, right: 12.w),
          child: Column(
            children: [
              ProfilePhoto(),
              SizedBox(height: 10.h),
              SkillsEmptyCard(
                onAdd: () {
                  debugPrint('Add skills clicked');
                },
              ),
              SizedBox(height: 20.h),
              ResumeUploadCard(
                onTap: () {
                  CustomBottomSheet.show(
                    context,
                    onGalleryTab: () {},
                    onCameraTab: () {},
                  );
                  debugPrint('Upload resume clicked');
                },
              ),

              //  SizedBox(height: 10.h),
              SettingsView(),
              SizedBox(height: 10.h),

              GestureDetector(
                onTap: () async {
                  final AuthController controller = Get.find<AuthController>();
                  await controller.clearSession();
                  Get.offAllNamed(AppRoutes.loginView);
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(10),
                  //  margin: EdgeInsets.(),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Color.fromARGB(158, 239, 83, 80)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout, size: 25, color: Colors.red),
                      SizedBox(width: 10.w),
                      Text(
                        'Logout',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
