import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:job_hive/core/routes/app_routes.dart';
import 'package:url_launcher/url_launcher.dart';

class JobDetailsController extends GetxController with WidgetsBindingObserver {
  final RxBool isApplicationUrlOpened = false.obs;
  Uri? _applicationUrl;
  String _companyName = '';
  String _jobTitle = '';

  @override
  void onInit() {
    super.onInit();

    // App lifecycle observe karna start
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void onClose() {
    // Memory leak avoid karne ke liye observer remove
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && isApplicationUrlOpened.value) {
      isApplicationUrlOpened.value = false;

      final Uri? applicationUrl = _applicationUrl;
      _applicationUrl = null;

      if (applicationUrl != null) {
        Get.toNamed(
          AppRoutes.applySuccessScreen,
          arguments: {
            'url': applicationUrl.toString(),
            'companyName': _companyName,
            'title': _jobTitle,
          },
        );
      }
    }
  }

  Future<void> openApplicationUrl(
    String url, {
    required String companyName,
    required String title,
  }) async {
    if (url.isEmpty) {
      Get.snackbar(
        "Link unavailable",
        "Application link is not available for this job.",
      );
      return;
    }

    final Uri applicationUrl = Uri.parse(url);

    final bool launched = await launchUrl(
      applicationUrl,
      mode: LaunchMode.externalApplication,
    );

    if (launched) {
      _applicationUrl = applicationUrl;
      _companyName = companyName;
      _jobTitle = title;
      isApplicationUrlOpened.value = true;
    } else {
      Get.snackbar("Error", "Could not open application link.");
    }
  }
}
