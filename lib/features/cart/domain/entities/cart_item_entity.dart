import 'package:equatable/equatable.dart';

class CartItemEntity extends Equatable {
  final String id;
  final String name;
  final double price;
  final int quantity;

  const CartItemEntity({required this.id, required this.name, required this.price, required this.quantity});

  CartItemEntity copyWith({int? quantity}) {
    return CartItemEntity(id: id, name: name, price: price, quantity: quantity ?? this.quantity);
  }

  @override
  List<Object?> get props => [id, name, price, quantity];
}
