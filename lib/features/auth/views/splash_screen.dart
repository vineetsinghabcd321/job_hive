import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:job_hive/core/constants/app_assets.dart';
import 'package:job_hive/core/routes/app_routes.dart';
import 'package:job_hive/features/auth/controllers/auth_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AuthController controller = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      // Get.toNamed(AppRoutes.mainBottonNav);
      checkSession();
    });
  }

  // Check Session
  Future<void> checkSession() async {
    final bool isLoggedIn = await controller.getSession();

    if (isLoggedIn) {
      Get.offAllNamed(AppRoutes.mainBottonNav);
    } else {
      Get.toNamed(AppRoutes.loginView);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppAssets.jobHiveLogo, width: 250.w),
            SizedBox(height: 10.h),
            const Text(
              'JOB HIVE',
              style: TextStyle(
                color: Colors.black,
                fontSize: 34,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
