import 'package:get/instance_manager.dart';
import 'package:job_hive/features/bottom_nav/controller/botton_nav_controller.dart';

class BottomBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottonNavController>(() => BottonNavController());
  }
}
