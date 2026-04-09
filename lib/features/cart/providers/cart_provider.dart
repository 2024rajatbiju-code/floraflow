import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../plants/models/plant.dart';
import '../models/cart_item.dart';

final cartProvider = NotifierProvider<CartNotifier, List<CartItem>>(() {
  return CartNotifier();
});

class CartNotifier extends Notifier<List<CartItem>> {
  @override
  List<CartItem> build() => [];

  void addPlant(Plant plant) {
    final index = state.indexWhere((item) => item.plant.id == plant.id);
    if (index >= 0) {
      // Increase quantity
      final currentItem = state[index];
      final newItems = [...state];
      newItems[index] = currentItem.copyWith(quantity: currentItem.quantity + 1);
      state = newItems;
    } else {
      // Add new item
      state = [...state, CartItem(plant: plant)];
    }
  }

  void removePlant(String plantId) {
    state = state.where((item) => item.plant.id != plantId).toList();
  }

  void decrementQuantity(String plantId) {
    final index = state.indexWhere((item) => item.plant.id == plantId);
    if (index >= 0) {
      final currentItem = state[index];
      if (currentItem.quantity > 1) {
        final newItems = [...state];
        newItems[index] = currentItem.copyWith(quantity: currentItem.quantity - 1);
        state = newItems;
      } else {
        removePlant(plantId);
      }
    }
  }

  void clearCart() {
    state = [];
  }

  double get totalCartPrice {
    return state.fold(0, (total, item) => total + item.totalPrice);
  }
}
