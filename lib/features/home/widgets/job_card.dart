import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:job_hive/core/constants/app_colors.dart';
import 'package:job_hive/core/constants/app_text_style.dart';
import 'package:job_hive/features/home/models/job_data_model.dart';
import 'package:job_hive/features/home/widgets/company_logo.dart';

class JobCard extends StatelessWidget {
  const JobCard({required this.job, super.key});

  final Datum job;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 14.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CompanyLogo(
                companyName: job.companyName,
                //  color: AppColors.primaryBlue,
              ),

              SizedBox(width: 12.w),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8.w,
                        runSpacing: 4.h,
                        children: [
                          Text(
                            job.companyName,
                            style: AppTextStyle.jobCompany.copyWith(
                              fontSize: 15.sp,
                            ),
                          ),
                          if (job.tags.isNotEmpty)
                            _TagChip(label: job.tags.first),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.bookmark_border_rounded,
                      color: AppColors.detailText,
                      size: 25.sp,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(
            job.title,
            style: AppTextStyle.jobTitle.copyWith(fontSize: 14.sp),
          ),
          SizedBox(height: 14.h),
          Wrap(
            spacing: 12.w,
            runSpacing: 8.h,
            children: [
              _JobDetail(
                icon: Icons.location_on_rounded,
                label: job.remote ? 'Remote' : job.location,
              ),
              _JobDetail(
                icon: Icons.business_center_rounded,
                label: _categoryLabel(job.tags),
              ),
              _JobDetail(
                icon: Icons.access_time_filled_rounded,
                label: _jobTypeLabel(job.jobTypes),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static String _categoryLabel(List<String> tags) {
    return tags.length > 1 ? tags[1] : 'General';
  }

  static String _jobTypeLabel(List<JobType> jobTypes) {
    if (jobTypes.isEmpty) return 'Full-time';

    switch (jobTypes.first) {
      case JobType.CONTRACT_PART_TIME:
        return 'Part-time';
      case JobType.FULL_TIME:
      case JobType.FULLTIME_PERMANENT:
      case JobType.FULL_TIME_EMPLOYEE:
      case JobType.JOB_TYPE_FULL_TIME:
        return 'Full-time';
      case JobType.EXPERIENCED:
      case JobType.PERMANENT:
        return 'Permanent';
    }
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: AppColors.tagBackground,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(label, style: AppTextStyle.jobTag.copyWith(fontSize: 11.sp)),
    );
  }
}

class _JobDetail extends StatelessWidget {
  const _JobDetail({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColors.detailText, size: 17.sp),
        SizedBox(width: 5.w),
        Flexible(
          child: Text(
            label,
            style: AppTextStyle.jobDetail.copyWith(fontSize: 12.sp),
            overflow: TextOverflow.ellipsis,
            //  maxLines: 1,
          ),
        ),
      ],
    );
  }
}
