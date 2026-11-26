import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_hive/core/constants/app_colors.dart';
import 'package:job_hive/core/constants/app_text_style.dart';
import 'package:job_hive/core/utils/date_helper.dart';
import 'package:job_hive/features/home/models/job_data_model.dart';
import 'package:job_hive/features/home/widgets/company_logo.dart';

class JobDetailsHeader extends StatelessWidget {
  const JobDetailsHeader({required this.job, super.key});

  final Datum job;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(22.w, 20.h, 22.w, 20.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(26.r),
        border: Border.all(color: AppColors.cardBorder),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CompanyLogo(
                companyName: job.companyName,
                //   color: AppColors.primaryBlue,
                size: 54,
                fontSize: 28,
              ),
              SizedBox(width: 22.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job.companyName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyle.jobCompany.copyWith(
                        color: AppColors.cardText,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 3.h),

                    Text(
                      DateHelper.formatPostedDate(job.createdAt),
                      style: AppTextStyle.jobCompany.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 15.h),
          Text(
            job.title,
            style: AppTextStyle.jobTitle.copyWith(
              color: AppColors.cardText,
              fontSize: 15.sp,
              fontWeight: FontWeight.w700,
              height: 1.18,
            ),
          ),
        ],
      ),
    );
  }
}
