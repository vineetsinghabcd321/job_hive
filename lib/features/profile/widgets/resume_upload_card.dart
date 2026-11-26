import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResumeUploadCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  const ResumeUploadCard({
    super.key,
    this.title = 'Upload your resume',
    this.subtitle = 'PDF, max 5 MB',
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: DottedBorder(
        options: RoundedRectDottedBorderOptions(
          color: const Color(0xFFC7D2FE),
          strokeWidth: 2.5,
          dashPattern: const [8, 4],
          radius: const Radius.circular(18),
          padding: EdgeInsets.zero,
        ),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 20.w, horizontal: 16.h),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F6FF),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFE5E7EB),
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  Icons.cloud_upload_outlined,
                  color: Color(0xFF4563F0),
                  size: 30,
                ),
              ),

              SizedBox(height: 8.h),

              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF172033),
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 4.h),

              Text(
                subtitle,
                style: const TextStyle(fontSize: 16, color: Color(0xFF737B8C)),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
