import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:job_hive/features/profile/controllers/image_picker_controller.dart';
import 'package:job_hive/features/profile/repositories/profile_repository.dart';
import 'package:job_hive/features/profile/services/profile_storage_service.dart';

class ProfileController extends GetxController {
  final ImagePickerController imagePickerController;
  final ProfileStorageService storageService;
  final ProfileRepository repository;
  ProfileController({
    required this.imagePickerController,
    required this.storageService,
    required this.repository,
  });

  final RxString profileImageUrl = ''.obs;
  final RxBool isUploading = false.obs;
  final RxBool isLoading = false.obs;

  String? get uid => FirebaseAuth.instance.currentUser?.uid;

  @override
  void onInit() {
    super.onInit();
    fetchProfileImage();
  }

  // Upload selected image
  Future<void> uploadProfileImage() async {
    final image = imagePickerController.selectedImage.value;
    final userId = uid;

    if (image == null || userId == null) {
      Get.snackbar('Error', 'Please select an image first');
      return;
    }

    try {
      isUploading.value = true;

      // Upload image to Firebase Storage
      final imageUrl = await storageService.uploadProfileImage(
        image: image,
        uid: userId,
      );

      // Save image URL in Firestore
      await repository.saveProfileImageUrl(uid: userId, imageUrl: imageUrl);

      // Update UI
      profileImageUrl.value = imageUrl;
      imagePickerController.selectedImage.value = null;

      Get.snackbar('Success', 'Profile photo uploaded successfully');
    } catch (e) {
      Get.snackbar('Error', 'Image upload failed: $e');
    } finally {
      isUploading.value = false;
    }
  }

  // Fetch existing profile image
  Future<void> fetchProfileImage() async {
    final userId = uid;
    if (userId == null) return;
    try {
      isLoading.value = true;
      final imageUrl = await repository.getProfileImageUrl(userId);
      profileImageUrl.value = imageUrl ?? '';
    } catch (e) {
      Get.snackbar('Error', 'Unable to load profile photo');
    } finally {
      isLoading.value = false;
    }
  }
}
