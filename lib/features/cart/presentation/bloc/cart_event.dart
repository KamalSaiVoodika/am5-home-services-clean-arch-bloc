import 'package:am5_home_services_clean_arch_bloc/features/cart/domain/entities/cart_item_entity.dart';
import 'package:equatable/equatable.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();
  @override
  List<Object?> get props => [];
}

class LoadCartEvent extends CartEvent {
  const LoadCartEvent();
}

class AddToCartEvent extends CartEvent {
  final CartItemEntity item;
  const AddToCartEvent(this.item);

  @override
  List<Object?> get props => [item];
}

class UpdateQuantityEvent extends CartEvent {
  final String id;
  final int delta;
  const UpdateQuantityEvent(this.id, this.delta);

  @override
  List<Object?> get props => [id, delta];
}