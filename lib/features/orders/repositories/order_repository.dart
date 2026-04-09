import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/order.dart';

final orderRepositoryProvider = Provider((ref) => OrderRepository(FirebaseFirestore.instance));

class OrderRepository {
  final FirebaseFirestore _firestore;

  OrderRepository(this._firestore);

  Future<void> createOrder(CustomerOrder order) async {
    final docRef = _firestore.collection('orders').doc();
    final newOrder = CustomerOrder(
      id: docRef.id,
      customerId: order.customerId,
      items: order.items,
      totalAmount: order.totalAmount,
      status: order.status,
      createdAt: order.createdAt,
      vendorIds: order.vendorIds,
    );
    await docRef.set(newOrder.toMap());
  }

  Stream<List<CustomerOrder>> getUserOrders(String customerId) {
    return _firestore
        .collection('orders')
        .where('customerId', isEqualTo: customerId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => CustomerOrder.fromMap(doc.data(), doc.id)).toList());
  }

  Stream<List<CustomerOrder>> getVendorOrders(String vendorId) {
    return _firestore
        .collection('orders')
        .where('vendorIds', arrayContains: vendorId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => CustomerOrder.fromMap(doc.data(), doc.id)).toList());
  }
}
