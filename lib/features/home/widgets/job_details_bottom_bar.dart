import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_hive/core/constants/app_colors.dart';
import 'package:job_hive/core/routes/app_routes.dart';
import 'package:job_hive/features/home/controllers/job_details_controller.dart';
import 'package:job_hive/features/home/widgets/apply_bottom_sheet_content.dart.dart';

class JobDetailsBottomBar extends StatelessWidget {
  const JobDetailsBottomBar({
    super.key,
    required this.controller,
    this.onApply,
    this.onSave,
    required this.companyName,
    required this.title,
    required this.url,
  });

  final JobDetailsController controller;
  final VoidCallback? onApply;
  final VoidCallback? onSave;
  final String companyName;
  final String title;
  final String url;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(34.r),
          border: Border.all(color: AppColors.cardBorder),
          boxShadow: const [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 12,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(
              width: 70.w,
              height: 70.w,
              child: OutlinedButton(
                onPressed: () {
                  Get.toNamed(
                    AppRoutes.applySuccessScreen,
                    arguments: {
                      'url': url,
                      'companyName': companyName,
                      'title': title,
                    },
                  );
                },
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  side: BorderSide(color: AppColors.bitwarden, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22.r),
                  ),
                ),
                child: Icon(
                  Icons.bookmark_border_rounded,
                  color: AppColors.bitwarden,
                  size: 32.sp,
                ),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: SizedBox(
                // height: 50.w,
                child: ElevatedButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (BuildContext context) {
                        return ApplyBottomSheetContent(
                          controller: controller,
                          companyName: companyName,
                          title: title,
                          url: url,
                        );
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.h,
                      vertical: 10.w,
                    ),
                    backgroundColor: AppColors.bitwarden,
                    foregroundColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22.r),
                    ),
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Apply Now',
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 10.w),
                      Icon(Icons.north_east, size: 24.sp),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
