import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_hive/features/bottom_nav/controller/botton_nav_controller.dart';
import 'package:job_hive/features/bottom_nav/widget/bottom_view.dart';
import 'package:job_hive/features/home/views/home_view.dart';
import 'package:job_hive/features/profile/views/profile_view.dart';
import 'package:job_hive/features/saved/views/saved_view.dart';

class MainBottonNav extends StatelessWidget {
  MainBottonNav({super.key});
  final controller = Get.find<BottonNavController>();
  final pages = [HomeView(), HomeView(), SavedView(), ProfileView()];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: IndexedStack(
          index: controller.selectedIndex.value,
          children: pages,
        ),
        bottomNavigationBar: BottomView(
          selectedIndex: controller.selectedIndex.value,
          onTap: controller.changeTab,
        ),
      );
    });
  }
}
