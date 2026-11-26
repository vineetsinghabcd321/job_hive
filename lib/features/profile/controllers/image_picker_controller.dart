import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:job_hive/features/profile/services/image_picker_service.dart';
import 'package:job_hive/features/profile/widgets/custom_bottom_sheet.dart';

class ImagePickerController extends GetxController {
  final ImagePickerService _imagePickerService = ImagePickerService();

  final Rxn<XFile> selectedImage = Rxn<XFile>();

  Future<void> pickImage(ImageSource source) async {
    final XFile? image = await _imagePickerService.pickImage(source);

    if (image != null) {
      selectedImage.value = image;
    }
  }

  void showImageSourceSheet(BuildContext context) {
    CustomBottomSheet.show(
      context,
      onGalleryTab: () {
        Navigator.pop(context);
        pickImage(ImageSource.gallery);
      },
      onCameraTab: () {
        Navigator.pop(context);
        pickImage(ImageSource.camera);
      },
    );
  }
}
