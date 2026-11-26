import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart';

class ProfileStorageService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Apne bucket ka exact name yahan likhna
  final String bucketName = 'images';

  Future<String> uploadProfileImage({
    required XFile image,
    required String uid,
  }) async {
    try {
      final file = File(image.path);

      final String filePath =
          '$uid/profile_${DateTime.now().millisecondsSinceEpoch}.jpg';

      print('Starting image upload...');
      print('Bucket: $bucketName');
      print('File path: $filePath');

      final uploadedPath = await _supabase.storage
          .from(bucketName)
          .upload(filePath, file);

      print('Image uploaded successfully!');
      print('Uploaded path: $uploadedPath');

      // Use filePath instead of uploadedPath
      final imageUrl = _supabase.storage
          .from(bucketName)
          .getPublicUrl(filePath);

      print('Image URL: $imageUrl');

      return imageUrl;
    } on StorageException catch (e) {
      print('Storage Error: ${e.message}');
      print('Status: ${e.statusCode}');
      rethrow;
    } catch (e) {
      print('Upload Error: $e');
      rethrow;
    }
  }
}
