import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:job_hive/core/constants/app_text_style.dart';
import 'package:job_hive/features/profile/controllers/image_picker_controller.dart';
import 'package:job_hive/features/profile/controllers/profile_controller.dart';
import 'package:job_hive/features/profile/widgets/custom_bottom_sheet.dart';
import 'package:job_hive/features/profile/widgets/start_card.dart';

class ProfilePhoto extends StatelessWidget {
  ProfilePhoto({super.key});

  //final ImagePickerController controller = Get.put(ImagePickerController());

  final ImagePickerController controller = Get.find<ImagePickerController>();
  final ProfileController profileController = Get.find<ProfileController>();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: Card(
            elevation: 3,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),

              //  side: BorderSide(color: const Color(0xFFE5E7EB), width: 1.5),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 15.h),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Obx(() {
                        final image = controller.selectedImage.value;
                        final imageUrl =
                            profileController.profileImageUrl.value;
                        return CircleAvatar(
                          radius: 35.r,
                          backgroundImage: image != null
                              ? FileImage(File(image.path))
                              : imageUrl.isNotEmpty
                              ? NetworkImage(imageUrl)
                              : null,
                          child: image == null && imageUrl.isEmpty
                              ? Icon(Icons.person_outline, size: 30)
                              : null,
                        );
                      }),
                      Positioned(
                        bottom: 1,
                        right: 2,
                        child: InkWell(
                          onTap: () {
                            CustomBottomSheet.show(
                              context,
                              onGalleryTab: () {
                                controller.pickImage(ImageSource.gallery);
                              },
                              onCameraTab: () {
                                controller.pickImage(ImageSource.camera);
                              },
                            );
                          },
                          child: CircleAvatar(
                            backgroundColor: Color(0xFF405DE6),
                            radius: 10.r,
                            child: Icon(
                              Icons.add,
                              size: 20,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Text("Vineet Singh", style: AppTextStyle.simpleText),
                  Text("vineet@yopmail.com", style: AppTextStyle.filledName),

                  Obx(() {
                    final image = controller.selectedImage.value;

                    if (image == null) {
                      return SizedBox.shrink();
                    }

                    return Padding(
                      padding: EdgeInsets.only(top: 12.h),
                      child: SizedBox(
                        width: 150.w,
                        child: ElevatedButton.icon(
                          onPressed: profileController.isUploading.value
                              ? null
                              : () {
                                  profileController.uploadProfileImage();
                                },
                          icon: Icon(Icons.cloud_upload),
                          label: Text(
                            profileController.isUploading.value
                                ? "Uploading..."
                                : "Save Photo",
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),

        SizedBox(height: 10.h),

        Container(
          padding: EdgeInsets.symmetric(vertical: 10.w, horizontal: 10.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5),
            color: Colors.white,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    "Complete your profile",
                    style: TextStyle(color: Colors.black),
                  ),
                  Spacer(),
                  Text("20%", style: TextStyle(color: Colors.black)),
                ],
              ),

              Text(
                "Add skills and resume to get better job matches and apply faster.",
                style: AppTextStyle.addSkillAndResume,
              ),
            ],
          ),
        ),
        SizedBox(height: 10.h),

        Row(
          children: [
            Expanded(child: StatCard(count: 0, title: "Applied")),
            SizedBox(width: 10.w),
            Expanded(child: StatCard(count: 0, title: "Saved")),
            SizedBox(width: 10.w),
            Expanded(child: StatCard(count: 0, title: "Interviews")),
          ],
        ),

        SizedBox(height: 15.h),
        Text("Skills", style: AppTextStyle.simpleText),
      ],
    );
  }
}
