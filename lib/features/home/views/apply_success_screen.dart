import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_hive/core/constants/app_assets.dart';
import 'package:job_hive/core/constants/app_colors.dart';
import 'package:job_hive/core/constants/app_strings.dart';
import 'package:job_hive/core/constants/app_text_style.dart';
import 'package:job_hive/core/routes/app_routes.dart';
import 'package:job_hive/features/home/widgets/company_logo.dart';
import 'package:job_hive/widgets/custom_elevated_button.dart';
import 'package:job_hive/widgets/custom_widget_text.dart';
import 'package:url_launcher/url_launcher.dart';

class ApplySuccessScreen extends StatelessWidget {
  const ApplySuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments = Get.arguments;
    final Map<String, dynamic> job = arguments is Map<String, dynamic>
        ? arguments
        : {};
    final applicationUrl = switch (job['url'] ?? arguments) {
      String url => url,
      Uri uri => uri.toString(),
      _ => '',
    };
    final companyName = job['companyName'] is String
        ? job['companyName'] as String
        : '';
    final jobTitle = job['title'] is String ? job['title'] as String : '';

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.only(
          top: 70.h,
          left: 15.w,
          right: 15.w,
          bottom: 50.h,
        ),
        child: Column(
          children: [
            CircleAvatar(
              radius: 35.sp,
              backgroundColor: Colors.green.withValues(alpha: .3),

              child: Image.asset(AppAssets.checkIcon),
            ),
            SizedBox(height: 10.h),
            CustomWidgetText(
              text: AppStrings.welcomeBack,
              style: AppTextStyle.nameStyle,
            ),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 28.h),
              child: CustomWidgetText(
                text: AppStrings.didYousubmitYourApplication,
                size: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF6B7280),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 20.h),

            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(width: 1, color: Colors.grey),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CompanyLogo(companyName: companyName),

                  SizedBox(width: 10.w),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomWidgetText(
                        text: jobTitle,
                        fontWeight: FontWeight.w700,
                        size: 17,
                      ),
                      Text(companyName),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),

            customElevatedButton(
              text: AppStrings.yesIApplies,
              radius: 12,
              onPressed: () {
                Get.toNamed(AppRoutes.homeScreen);
              },
            ),
            SizedBox(height: 10.h),
            customElevatedButton(
              text: AppStrings.notYetTakeMeBack,
              radius: 12,
              color: Colors.white,
              textColor: AppColors.primaryBlue,

              onPressed: () async {
                if (applicationUrl.isNotEmpty) {
                  final uri = Uri.parse(applicationUrl);
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
