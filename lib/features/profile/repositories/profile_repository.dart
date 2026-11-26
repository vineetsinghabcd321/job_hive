import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

class ProfileRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  //Save Profile Image url
  Future<void> saveProfileImageUrl({
    required String uid,
    required String imageUrl,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'profileImageUrl': imageUrl,
    }, SetOptions(merge: true));
  }

  //Fetch profile image url
  Future<String?> getProfileImageUrl(String uid) async {
    final document = await _firestore.collection('users').doc(uid).get();

    if (document.exists) {
      return document.data()?['profileImageUrl'] as String?;
    }

    return null;
  }
}
