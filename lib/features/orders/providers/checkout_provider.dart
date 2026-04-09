import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../cart/providers/cart_provider.dart';
import '../../auth/providers/user_provider.dart';
import '../models/order.dart';
import '../repositories/order_repository.dart';

final checkoutProvider = Provider((ref) {
  return CheckoutService(ref);
});

class CheckoutService {
  final Ref _ref;

  CheckoutService(this._ref);

  Future<void> checkout() async {
    final userContainer = _ref.read(appUserProvider).value;
    if (userContainer == null) {
      throw Exception('User not logged in');
    }

    final cartItems = _ref.read(cartProvider);
    if (cartItems.isEmpty) {
      throw Exception('Cart is empty');
    }

    final totalAmount = _ref.read(cartProvider.notifier).totalCartPrice;

    // Collect distinct vendor IDs from the cart
    final vendorIds = cartItems.map((item) => item.plant.vendorId).toSet().toList();

    final order = CustomerOrder(
      id: '', // Will be assigned by repository
      customerId: userContainer.uid,
      items: cartItems,
      totalAmount: totalAmount,
      status: 'Pending',
      createdAt: DateTime.now(),
      vendorIds: vendorIds,
    );

    final repository = _ref.read(orderRepositoryProvider);
    await repository.createOrder(order);

    // Clear cart upon successful order
    _ref.read(cartProvider.notifier).clearCart();
  }
}

final userOrdersProvider = StreamProvider<List<CustomerOrder>>((ref) {
  final userId = ref.watch(appUserProvider).value?.uid;
  if (userId == null) return Stream.value([]);
  return ref.watch(orderRepositoryProvider).getUserOrders(userId);
});

final vendorOrdersProvider = StreamProvider<List<CustomerOrder>>((ref) {
  final vendorId = ref.watch(appUserProvider).value?.uid;
  if (vendorId == null) return Stream.value([]);
  return ref.watch(orderRepositoryProvider).getVendorOrders(vendorId);
});
