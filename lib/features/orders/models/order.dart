import 'package:cloud_firestore/cloud_firestore.dart';
import '../../cart/models/cart_item.dart';
import '../../plants/models/plant.dart';

class CustomerOrder {
  final String id;
  final String customerId;
  final List<CartItem> items;
  final double totalAmount;
  final String status;
  final DateTime createdAt;
  final List<String> vendorIds;

  CustomerOrder({
    required this.id,
    required this.customerId,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
    required this.vendorIds,
  });

  Map<String, dynamic> toMap() {
    return {
      'customerId': customerId,
      'items': items.map((e) => {
        'plantId': e.plant.id,
        'vendorId': e.plant.vendorId, // Important for vendor dashboard
        'name': e.plant.name,
        'price': e.plant.price,
        'imageUrl': e.plant.imageUrl,
        'quantity': e.quantity,
      }).toList(),
      'totalAmount': totalAmount,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
      'vendorIds': vendorIds,
    };
  }

  factory CustomerOrder.fromMap(Map<String, dynamic> map, String docId) {
    return CustomerOrder(
      id: docId,
      customerId: map['customerId'] ?? '',
      items: (map['items'] as List<dynamic>?)?.map((e) {
        return CartItem(
          quantity: e['quantity'] ?? 1,
          plant: Plant(
            id: e['plantId'] ?? '',
            vendorId: e['vendorId'] ?? '',
            name: e['name'] ?? '',
            price: (e['price'] ?? 0).toDouble(),
            stock: 0,
            category: '',
            careInstructions: const {},
            imageUrl: e['imageUrl'] ?? '',
            createdAt: DateTime.now(),
          ),
        );
      }).toList() ?? [],
      totalAmount: (map['totalAmount'] ?? 0).toDouble(),
      status: map['status'] ?? 'Pending',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      vendorIds: List<String>.from(map['vendorIds'] ?? []),
    );
  }
}
