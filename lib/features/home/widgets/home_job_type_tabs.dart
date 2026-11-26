import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_hive/features/home/controllers/home_controller.dart';

class HomeJobTypeTabs extends StatelessWidget {
  HomeJobTypeTabs({super.key});

  final HomeController controller = Get.find<HomeController>();
  final List<String> jobTypes = ['All', 'Full-Time', 'Part-Time', 'Remote'];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final selectedTab = controller.selectedTab.value;
      return SizedBox(
        height: 35.w,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(jobTypes.length, (index) {
              final isSelected = selectedTab == index;

              return GestureDetector(
                onTap: () => controller.changeJobType(index),
                child: Container(
                  margin: EdgeInsets.only(
                    right: index == jobTypes.length - 1 ? 0 : 10.w,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 13.w,
                    // vertical: 4.w,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.blueAccent : Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      width: 1,
                      color: const Color.fromARGB(130, 158, 158, 158),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      jobTypes[index],
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: isSelected ? Colors.white : Colors.grey,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      );
    });
  }
}
