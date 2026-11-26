import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_hive/core/constants/app_text_style.dart';

class CustomBottomSheet {
  static void show(
    BuildContext context, {
    required VoidCallback? onGalleryTab,
    required VoidCallback? onCameraTab,
  }) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SizedBox(
          height: 250.h,
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    width: 60.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFFC9CEDB),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),

                const Text('Select Image', style: AppTextStyle.simpleText),

                const Text(
                  'Choose an option to add a photo',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF6B7280),
                  ),
                ),
                SizedBox(height: 10.h),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                    onGalleryTab?.call();
                  },
                  child: Card(
                    //       margin: EdgeInsets.only(left: 15, right: 15),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 8.w,
                              horizontal: 6.h,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blue.withAlpha(45),
                              // border: Border.all(width: 1, color: Colors.grey),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.photo_library_outlined,
                              color: Colors.blue,
                              size: 23,
                            ),
                          ),

                          SizedBox(width: 10.w),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Gallery", style: AppTextStyle.simpleText),
                              Text(
                                "Choose from your photos",
                                style: AppTextStyle.addSkillAndResume,
                              ),
                            ],
                          ),
                          Spacer(),

                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 20,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 10.h),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                    onCameraTab?.call();
                  },
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 8.w,
                              horizontal: 6.h,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.purple.withAlpha(45),
                              // border: Border.all(width: 1, color: Colors.purple),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.photo_camera_outlined,
                              color: Colors.purple,
                              size: 23,
                            ),
                          ),

                          SizedBox(width: 10.w),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Camera", style: AppTextStyle.simpleText),
                              Text(
                                "Take a new photo",
                                style: AppTextStyle.addSkillAndResume,
                              ),
                            ],
                          ),
                          Spacer(),

                          Icon(
                            Icons.arrow_forward_ios_sharp,
                            color: Colors.black,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
