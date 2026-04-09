import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/plant.dart';

final plantRepositoryProvider = Provider((ref) => PlantRepository(FirebaseFirestore.instance));

class PlantRepository {
  final FirebaseFirestore _firestore;

  PlantRepository(this._firestore);

  // Future method for adding a plant
  Future<void> addPlant(Plant plant) async {
    // Generate id locally or let firebase do it - here we let firebase do it if we map it correctly, 
    // but better to create a doc reference and use its ID
    final docRef = _firestore.collection('plants').doc();
    final newPlant = Plant(
      id: docRef.id,
      vendorId: plant.vendorId,
      name: plant.name,
      price: plant.price,
      stock: plant.stock,
      category: plant.category,
      careInstructions: plant.careInstructions,
      imageUrl: plant.imageUrl,
      createdAt: plant.createdAt,
    );
    await docRef.set(newPlant.toMap());
  }

  // Stream of all plants (for customer browsing)
  Stream<List<Plant>> getPlants() {
    return _firestore.collection('plants')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => Plant.fromMap(doc.data(), doc.id)).toList());
  }

  // Stream of plants by vendor (for vendor dashboard)
  Stream<List<Plant>> getPlantsByVendor(String vendorId) {
    return _firestore.collection('plants')
        .where('vendorId', isEqualTo: vendorId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => Plant.fromMap(doc.data(), doc.id)).toList());
  }
}
