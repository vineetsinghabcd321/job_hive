import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_hive/core/constants/app_colors.dart';

class CompanyLogo extends StatelessWidget {
  const CompanyLogo({
    super.key,
    required this.companyName,
    //   required this.color,
    this.size,
    this.fontSize,
  });

  final String companyName;
  // final Color color;
  final double? size;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: (size ?? 42).w,
      height: (size ?? 42).w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primaryBlue,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(
        companyName.isEmpty ? '?' : companyName[0].toUpperCase(),
        style: TextStyle(
          color: Colors.white,
          fontSize: (fontSize ?? 21).sp,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
