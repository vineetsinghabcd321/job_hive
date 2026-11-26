import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_hive/core/constants/app_text_style.dart';
import 'package:job_hive/features/home/controllers/home_controller.dart';

class CustomAppBarItems extends StatelessWidget {
  CustomAppBarItems({super.key});

  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text("Hi, Vineet", style: AppTextStyle.nameStyle),
        SizedBox(height: 10.h),
        Text(
          "Find your next opportunity",
          style: AppTextStyle.findYourNextOpportunity,
        ),
        SizedBox(height: 10.h),

        TextFormField(
          onChanged: controller.searchJobs,
          decoration: InputDecoration(
            prefixIcon: Icon(Icons.search_outlined),
            hintText: "Search jobs, skills, companies....",
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(32)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(32),
              borderSide: BorderSide(color: Colors.grey),
            ),
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              vertical: 10.h,
              horizontal: 12.w,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(32),
              borderSide: BorderSide(color: Colors.blue),
            ),
          ),
        ),
      ],
    );
  }
}
