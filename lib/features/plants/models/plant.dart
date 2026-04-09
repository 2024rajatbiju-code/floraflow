import 'package:cloud_firestore/cloud_firestore.dart';

class Plant {
  final String id;
  final String vendorId;
  final String name;
  final double price;
  final int stock;
  final String category;
  final Map<String, String> careInstructions;
  final String imageUrl;
  final DateTime createdAt;

  Plant({
    required this.id,
    required this.vendorId,
    required this.name,
    required this.price,
    required this.stock,
    required this.category,
    required this.careInstructions,
    required this.imageUrl,
    required this.createdAt,
  });

  factory Plant.fromMap(Map<String, dynamic> data, String documentId) {
    return Plant(
      id: documentId,
      vendorId: data['vendorId'] ?? '',
      name: data['name'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      stock: data['stock'] ?? 0,
      category: data['category'] ?? '',
      careInstructions: Map<String, String>.from(data['careInstructions'] ?? {}),
      imageUrl: data['imageUrl'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'vendorId': vendorId,
      'name': name,
      'price': price,
      'stock': stock,
      'category': category,
      'careInstructions': careInstructions,
      'imageUrl': imageUrl,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
