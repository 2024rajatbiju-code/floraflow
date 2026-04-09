import '../../plants/models/plant.dart';

class CartItem {
  final Plant plant;
  int quantity;

  CartItem({required this.plant, this.quantity = 1});

  double get totalPrice => plant.price * quantity;

  CartItem copyWith({Plant? plant, int? quantity}) {
    return CartItem(
      plant: plant ?? this.plant,
      quantity: quantity ?? this.quantity,
    );
  }
}
