import 'package:get/get.dart';
import 'package:job_hive/features/profile/controllers/image_picker_controller.dart';
import 'package:job_hive/features/profile/controllers/profile_controller.dart';
import 'package:job_hive/features/profile/repositories/profile_repository.dart';
import 'package:job_hive/features/profile/services/profile_storage_service.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ImagePickerController>(() => ImagePickerController());

    Get.lazyPut<ProfileStorageService>(() => ProfileStorageService());

    Get.lazyPut<ProfileRepository>(() => ProfileRepository());

    Get.lazyPut<ProfileController>(
      () => ProfileController(
        imagePickerController: Get.find<ImagePickerController>(),
        storageService: Get.find<ProfileStorageService>(),
        repository: Get.find<ProfileRepository>(),
      ),
    );
  }
}
