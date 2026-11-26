import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_hive/core/constants/app_strings.dart';
import 'package:job_hive/core/constants/app_text_style.dart';
import 'package:job_hive/features/home/controllers/job_details_controller.dart';
import 'package:job_hive/features/home/widgets/company_logo.dart';
import 'package:job_hive/widgets/custom_elevated_button.dart';

class ApplyBottomSheetContent extends StatelessWidget {
  const ApplyBottomSheetContent({
    super.key,
    required this.controller,
    required this.companyName,
    required this.title,
    required this.url,
  });

  final JobDetailsController controller;
  final String companyName;
  final String title;
  final String url;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: 12.h,
        left: 15.w,
        right: 15.w,
        bottom: 25.h,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 120.h),
              child: Divider(thickness: 5, color: Color(0xFFD5D9E5)),
            ),
            SizedBox(height: 15.h),

            Row(
              children: [
                CompanyLogo(companyName: companyName),
                SizedBox(width: 10.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Apply to $companyName",
                        style: AppTextStyle.simpleText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      Text(
                        title,
                        style: AppTextStyle.filledName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.h),

            notesWidget(),
            SizedBox(height: 10.h),

            Text(
              "Keep ready",
              style: TextStyle(
                color: Colors.black,
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                Icon(Icons.check_circle_outline, size: 20, color: Colors.green),
                SizedBox(width: 10.w),
                Text(AppStrings.yourLatestCv),
              ],
            ),

            SizedBox(height: 5.h),
            Row(
              children: [
                Icon(Icons.check_circle_outline, size: 20, color: Colors.green),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    AppStrings.aShortNoteWhereYou,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(height: 5.h),
            Row(
              children: [
                Icon(Icons.check_circle_outline, size: 20, color: Colors.green),
                SizedBox(width: 10.w),
                Text(AppStrings.twoOrThreeQuotaWinsYou, maxLines: 2),
              ],
            ),
            SizedBox(height: 20.h),

            customElevatedButton(
              text: "Continue to application",
              icon: Icons.north_east,
              onPressed: () {
                controller.openApplicationUrl(
                  url,
                  companyName: companyName,
                  title: title,
                );
              },
            ),
            SizedBox(height: 15.h),
            Align(
              alignment: Alignment.center,
              child: Text(
                AppStrings.notNow,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF4F6285),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// noted widget with icon
Widget notesWidget() {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 15.w),
    decoration: BoxDecoration(
      color: Color(0xFFE1EDFF),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.north_east, color: Color(0xFF143E8F), size: 20),
        SizedBox(width: 10.w),
        Expanded(
          child: Text(
            AppStrings.notesText,
            style: TextStyle(
              color: Color(0xFF143E8F),
              fontSize: 12.sp,
              fontWeight: FontWeight.w300,
            ),
          ),
        ),
      ],
    ),
  );
}
