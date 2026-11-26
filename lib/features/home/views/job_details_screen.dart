import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_hive/core/constants/app_colors.dart';
import 'package:job_hive/core/utils/prepare_html_for_rendering.dart';
import 'package:job_hive/features/home/controllers/job_details_controller.dart';
import 'package:job_hive/features/home/models/job_data_model.dart';
import 'package:job_hive/features/home/widgets/job_details_bottom_bar.dart';
import 'package:job_hive/features/home/widgets/job_details_header.dart';
import 'package:job_hive/features/home/widgets/job_info_card.dart';
import 'package:job_hive/widgets/custom_widget_text.dart';
import 'package:readmore/readmore.dart';
import 'package:url_launcher/url_launcher.dart';

class JobDetailsScreen extends GetView<JobDetailsController> {
  JobDetailsScreen({super.key});

  static Datum? _lastJob;

  final List<Map<String, dynamic>> jobInfo = [
    {
      'icon': Icons.location_on_outlined,
      'title': 'Location',
      'value': 'Not specified',
    },
    {'icon': Icons.access_time, 'title': 'Job type', 'value': 'Full-time'},
    {'icon': Icons.home_outlined, 'title': 'Work mode', 'value': 'On-site'},
    {
      'icon': Icons.calendar_today_outlined,
      'title': 'Posted',
      'value': '28 Oct 2026',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final arguments = Get.arguments;
    if (arguments is Datum) {
      _lastJob = arguments;
    }
    final job = _lastJob;

    if (job == null) {
      return const Scaffold(body: Center(child: Text('Job data not found')));
    }

    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Get.back();
          },
          child: const Icon(Icons.arrow_back_ios, size: 22),
        ),
        title: const Text('Job details'),
      ),
      backgroundColor: AppColors.background,
      bottomNavigationBar: JobDetailsBottomBar(
        controller: controller,
        companyName: job.companyName,
        title: job.title,
        url: job.url,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            JobDetailsHeader(job: job),
            SizedBox(height: 10.h),
            GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.3,
              ),
              itemCount: jobInfo.length,
              itemBuilder: (BuildContext context, int index) {
                final items = jobInfo[index];
                return JobInfoCard(
                  icon: items['icon'],
                  title: items['title'],
                  value: items['value'],
                );
              },
            ),
            SizedBox(height: 25.h),
            CustomWidgetText(
              text: "About the role",
              color: Colors.black,
              fontWeight: FontWeight.w700,
              size: 18.sp,
            ),

            // convert this html data in simple formet way
            Html(
              data: prepareHtmlForRendering(job.description),
              onLinkTap: (url, attributes, element) async {
                if (url == null) return;

                final uri = Uri.tryParse(url);
                if (uri == null ||
                    !{
                      'http',
                      'https',
                      'mailto',
                    }.contains(uri.scheme.toLowerCase())) {
                  Get.snackbar('Invalid link', 'This link cannot be opened.');
                  return;
                }

                final launched = await launchUrl(
                  uri,
                  mode: LaunchMode.externalApplication,
                );
                if (!launched) {
                  Get.snackbar('Error', 'Could not open this link.');
                }
              },
            ),

            ReadMoreText(
              job.description,
              trimLines: 4,
              trimExpandedText: "Read Less",
              trimCollapsedText: "Read More",
            ),
          ],
        ),
      ),
    );
  }
}
