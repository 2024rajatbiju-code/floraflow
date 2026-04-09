import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final storageRepositoryProvider = Provider((ref) => StorageRepository(FirebaseStorage.instance));

class StorageRepository {
  final FirebaseStorage _storage;

  StorageRepository(this._storage);

  Future<String> uploadPlantImage(File imageFile, String vendorId) async {
    final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
    final storageRef = _storage.ref().child('plants/$vendorId/$fileName');
    
    // Upload the file and wait for completion
    await storageRef.putFile(
      imageFile,
      SettableMetadata(contentType: 'image/jpeg'),
    );
    
    // Get download URL from the same reference
    final downloadUrl = await storageRef.getDownloadURL();
    return downloadUrl;
  }
}
