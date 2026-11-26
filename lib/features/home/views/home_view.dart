import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_hive/core/constants/app_assets.dart';
import 'package:job_hive/core/routes/app_routes.dart';
import 'package:job_hive/features/home/controllers/home_controller.dart';
import 'package:job_hive/features/home/widgets/custom_app_bar_items.dart';
import 'package:job_hive/features/home/widgets/home_job_type_tabs.dart';
import 'package:job_hive/features/home/widgets/job_card.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    AppAssets.jobHiveLogoHorizontal,
                    width: 150.w,
                    height: 40.h,
                  ),
                  Spacer(),
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 25,
                    child: Icon(
                      Icons.notification_add_outlined,
                      color: Colors.black,
                      size: 20,
                    ),
                  ),
                ],
              ),
              CustomAppBarItems(),
              SizedBox(height: 16.h),

              HomeJobTypeTabs(),
              SizedBox(height: 16.h),
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (controller.errorMessage.isNotEmpty) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(controller.errorMessage.value),
                          SizedBox(height: 10.h),
                          ElevatedButton(
                            onPressed: controller.fetchJobs,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    );
                  }

                  if (controller.filterJobs.isEmpty) {
                    return const Center(child: Text('No job found'));
                  }
                  return ListView.builder(
                    itemCount: controller.filterJobs.length,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Get.toNamed(
                            AppRoutes.jobDetailsScreen,
                            arguments: controller.filterJobs[index],
                          );
                        },
                        child: JobCard(job: controller.filterJobs[index]),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
