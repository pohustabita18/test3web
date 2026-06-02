import 'dart:io';

class StorageService {
  Future<String> uploadProfileImage(String uid, File image) async {
    // Firebase Storage package is not available in the project dependencies.
    // Add `firebase_storage` to pubspec.yaml and restore packages for real upload support.
    return '';
  }
}
