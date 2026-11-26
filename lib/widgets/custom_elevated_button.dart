import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_hive/core/constants/app_colors.dart';

Widget customElevatedButton({
  final String? text,
  final VoidCallback? onPressed,
  final IconData? icon,
  final double? radius,
  final Color? color,
  final Color? textColor,
  final Color? borderColor,
  final double? height,
  final bool iconOnLeft = false,
}) {
  return SizedBox(
    width: double.infinity,
    height: height ?? 40.h,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? AppColors.primaryBlue,
        disabledBackgroundColor: color ?? AppColors.primaryBlue,
        foregroundColor: AppColors.white,
        disabledForegroundColor: AppColors.white,
        minimumSize: Size.fromHeight(height ?? 40.h),
        padding: EdgeInsets.symmetric(vertical: 4.h),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius ?? 22.r),
          side: BorderSide(width: 1, color: borderColor ?? Colors.grey),
        ),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null && iconOnLeft) ...[
            Icon(icon, size: 24, color: Colors.white),
            SizedBox(width: 10.w),
          ],
          Text(
            text ?? " ",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: textColor ?? Colors.white,
            ),
          ),
          if (icon != null && !iconOnLeft) ...[
            SizedBox(width: 10.w),
            Icon(icon, size: 20, color: Colors.white),
          ],
        ],
      ),
    ),
  );
}
