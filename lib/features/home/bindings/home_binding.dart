import 'package:get/get.dart';
import 'package:job_hive/core/network/api_clinet.dart';
import 'package:job_hive/features/home/controllers/home_controller.dart';
import 'package:job_hive/features/home/repositories/home_repository.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeRepository>(() => HomeRepository(Get.find<ApiClient>()));
    Get.lazyPut<HomeController>(
      () => HomeController(Get.find<HomeRepository>()),
    );
  }
}
